unit uPedidoService;

interface

uses
  Uni,
  uModelPedido,
  uModelPedidoItem,
  uModelCliente,
  System.Generics.Collections,
  uClienteRepository,
  uProdutoRepository,
  uPedidoRepository,
  uPedidoItemRepository;

type
  TPedidoService = class
  private
    FConnection: TUniConnection;
    FClienteRepo: TClienteRepository;
    FProdutoRepo: TProdutoRepository;
    FPedidoRepo: TPedidoRepository;
    FItemRepo: TPedidoItemRepository;
  public
    constructor Create(AConnection: TUniConnection);
    destructor Destroy; override;
    procedure CarregarClientes(AQuery: TUniQuery);
    function ObterCliente(const AId: Integer): TCliente;
    procedure ConsultarClientesPorNome(const AParteNome: string; AQuery: TUniQuery);
    procedure CarregarProdutosComEstoque(AQuery: TUniQuery);
    procedure CarregarItensPedido(const APedidoId: Integer; AQuery: TUniQuery);
    procedure CarregarListaPedidos(AQuery: TUniQuery);
    function CriarPedidoRascunho(const AClienteId: Integer): Integer;
    procedure AdicionarItem(const APedidoId, AProdutoId, AQuantidade: Integer);
    procedure FinalizarPedido(const APedidoId: Integer);
    procedure SalvarEnderecoPedido(const APedidoId: Integer; const ACep, ALogradouro, ABairro, ACidade,
      AUF: string);
    function ObterPedido(const APedidoId: Integer): TPedido;
    function ListarItens(const APedidoId: Integer): TArray<TPedidoItemLista>;
  end;

implementation

uses
  System.SysUtils,
  uLogger,
  uModelProduto;

constructor TPedidoService.Create(AConnection: TUniConnection);
begin
  inherited Create;
  FConnection := AConnection;
  FClienteRepo := TClienteRepository.Create(AConnection);
  FProdutoRepo := TProdutoRepository.Create(AConnection);
  FPedidoRepo := TPedidoRepository.Create(AConnection);
  FItemRepo := TPedidoItemRepository.Create(AConnection);
end;

destructor TPedidoService.Destroy;
begin
  FClienteRepo.Free;
  FProdutoRepo.Free;
  FPedidoRepo.Free;
  FItemRepo.Free;
  inherited;
end;

procedure TPedidoService.CarregarClientes(AQuery: TUniQuery);
begin
  FClienteRepo.CarregarLista(AQuery);
end;

function TPedidoService.ObterCliente(const AId: Integer): TCliente;
begin
  Result := FClienteRepo.ObterPorId(AId);
end;

procedure TPedidoService.ConsultarClientesPorNome(const AParteNome: string; AQuery: TUniQuery);
begin
  FClienteRepo.CarregarPorNome(AQuery, AParteNome);
end;

procedure TPedidoService.CarregarProdutosComEstoque(AQuery: TUniQuery);
begin
  FProdutoRepo.CarregarComEstoque(AQuery);
end;

procedure TPedidoService.CarregarItensPedido(const APedidoId: Integer; AQuery: TUniQuery);
begin
  FItemRepo.CarregarItensQuery(AQuery, APedidoId);
end;

procedure TPedidoService.CarregarListaPedidos(AQuery: TUniQuery);
begin
  FPedidoRepo.CarregarLista(AQuery);
end;

function TPedidoService.CriarPedidoRascunho(const AClienteId: Integer): Integer;
begin
  Result := FPedidoRepo.InserirRascunho(AClienteId);
end;

procedure TPedidoService.AdicionarItem(const APedidoId, AProdutoId, AQuantidade: Integer);
var
  Ped: TPedido;
  Prod: TProduto;
  Est: Integer;
  Total: Currency;
begin
  if AQuantidade <= 0 then
    raise Exception.Create('Quantidade deve ser maior que zero.');
  Ped := FPedidoRepo.ObterPedido(APedidoId);
  if Ped.Id = 0 then
    raise Exception.Create('Pedido não encontrado.');
  if SameText(Ped.Status, STATUS_FINALIZADO) then
    raise Exception.Create('Não é permitido alterar pedido finalizado.');
  Prod := FProdutoRepo.ObterPorId(AProdutoId);
  if Prod.Id = 0 then
    raise Exception.Create('Produto não encontrado.');
  Est := FProdutoRepo.ObterEstoque(AProdutoId);
  if Est < AQuantidade then
    raise Exception.CreateFmt('Estoque insuficiente para "%s". Disponível: %d.', [Prod.Nome, Est]);
  try
    FItemRepo.Inserir(APedidoId, AProdutoId, AQuantidade, Prod.Preco);
    Total := FItemRepo.CalcularTotalPedido(APedidoId);
    FPedidoRepo.AtualizarTotalEStatus(APedidoId, Total, STATUS_RASCUNHO);
  except
    on E: Exception do
    begin
      TLogger.Log('AdicionarItem: ' + E.ClassName + ' - ' + E.Message);
      raise;
    end;
  end;
end;

procedure TPedidoService.FinalizarPedido(const APedidoId: Integer);
var
  Ped: TPedido;
  Itens: TList<TPedidoItemLista>;
  R: TPedidoItemLista;
  Est: Integer;
  Total: Currency;
begin
  Ped := FPedidoRepo.ObterPedido(APedidoId);
  if Ped.Id = 0 then
    raise Exception.Create('Pedido não encontrado.');
  if not SameText(Ped.Status, STATUS_RASCUNHO) then
    raise Exception.Create('Apenas pedidos em rascunho podem ser finalizados.');
  Itens := TList<TPedidoItemLista>.Create;
  try
    FItemRepo.ListarPorPedido(APedidoId, Itens);
    if Itens.Count = 0 then
      raise Exception.Create('Pedido sem itens não pode ser finalizado.');
    for R in Itens do
    begin
      Est := FProdutoRepo.ObterEstoque(R.ProdutoId);
      if Est < R.Quantidade then
        raise Exception.CreateFmt(
          'Estoque insuficiente para finalizar. Produto id %d, necessário %d, disponível %d.',
          [R.ProdutoId, R.Quantidade, Est]);
    end;
    FConnection.StartTransaction;
    try
      for R in Itens do
        FProdutoRepo.BaixarEstoque(R.ProdutoId, R.Quantidade);
      Total := FItemRepo.CalcularTotalPedido(APedidoId);
      FPedidoRepo.AtualizarTotalEStatus(APedidoId, Total, STATUS_FINALIZADO);
      FConnection.Commit;
    except
      on E: Exception do
      begin
        FConnection.Rollback;
        TLogger.Log('FinalizarPedido: ' + E.ClassName + ' - ' + E.Message);
        raise;
      end;
    end;
  finally
    Itens.Free;
  end;
end;

procedure TPedidoService.SalvarEnderecoPedido(const APedidoId: Integer; const ACep, ALogradouro, ABairro,
  ACidade, AUF: string);
var
  Ped: TPedido;
begin
  Ped := FPedidoRepo.ObterPedido(APedidoId);
  if Ped.Id = 0 then
    raise Exception.Create('Pedido não encontrado.');
  if not SameText(Ped.Status, STATUS_RASCUNHO) then
    raise Exception.Create('Só é permitido alterar endereço em pedido em rascunho.');
  try
    FPedidoRepo.AtualizarEnderecoEntrega(APedidoId, ACep, ALogradouro, ABairro, ACidade, AUF);
  except
    on E: Exception do
    begin
      TLogger.Log('SalvarEnderecoPedido: ' + E.ClassName + ' - ' + E.Message);
      raise;
    end;
  end;
end;

function TPedidoService.ObterPedido(const APedidoId: Integer): TPedido;
begin
  Result := FPedidoRepo.ObterPedido(APedidoId);
end;

function TPedidoService.ListarItens(const APedidoId: Integer): TArray<TPedidoItemLista>;
var
  L: TList<TPedidoItemLista>;
begin
  L := TList<TPedidoItemLista>.Create;
  try
    FItemRepo.ListarPorPedido(APedidoId, L);
    Result := L.ToArray;
  finally
    L.Free;
  end;
end;

end.

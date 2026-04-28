unit uPedidoItemRepository;

interface

uses
  Uni, uModelPedidoItem, System.Generics.Collections;

type
  TPedidoItemRepository = class
  private
    FConnection: TUniConnection;
  public
    constructor Create(AConnection: TUniConnection);
    procedure Inserir(const APedidoId, AProdutoId, AQuantidade: Integer; const APrecoUnitario: Currency);
    procedure ListarPorPedido(const APedidoId: Integer; ALista: TList<TPedidoItemLista>);
    function CalcularTotalPedido(const APedidoId: Integer): Currency;
    procedure CarregarItensQuery(AQuery: TUniQuery; const APedidoId: Integer);
  end;

implementation

uses
  System.SysUtils, Data.DB;

constructor TPedidoItemRepository.Create(AConnection: TUniConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

procedure TPedidoItemRepository.Inserir(const APedidoId, AProdutoId, AQuantidade: Integer;
  const APrecoUnitario: Currency);
var
  Q: TUniQuery;
  LTotal: Currency;
begin
  LTotal := APrecoUnitario * AQuantidade;
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'INSERT INTO PedidoItens (PedidoId, ProdutoId, Quantidade, PrecoUnitario, Total) ' +
      'VALUES (:PedidoId, :ProdutoId, :Qtd, :Preco, :Tot)';
    Q.ParamByName('PedidoId').AsInteger := APedidoId;
    Q.ParamByName('ProdutoId').AsInteger := AProdutoId;
    Q.ParamByName('Qtd').AsInteger := AQuantidade;
    Q.ParamByName('Preco').AsCurrency := APrecoUnitario;
    Q.ParamByName('Tot').AsCurrency := LTotal;
    Q.Execute;
  finally
    Q.Free;
  end;
end;

procedure TPedidoItemRepository.ListarPorPedido(const APedidoId: Integer;
  ALista: TList<TPedidoItemLista>);
var
  Q: TUniQuery;
  R: TPedidoItemLista;
begin
  ALista.Clear;
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'SELECT i.Id, i.ProdutoId, p.Nome AS ProdutoNome, i.Quantidade, i.PrecoUnitario, i.Total ' +
      'FROM PedidoItens i INNER JOIN Produtos p ON p.Id = i.ProdutoId WHERE i.PedidoId = :Pid ORDER BY i.Id';
    Q.ParamByName('Pid').AsInteger := APedidoId;
    Q.Open;
    while not Q.Eof do
    begin
      R.ItemId := Q.FieldByName('Id').AsInteger;
      R.ProdutoId := Q.FieldByName('ProdutoId').AsInteger;
      R.ProdutoNome := Q.FieldByName('ProdutoNome').AsString;
      R.Quantidade := Q.FieldByName('Quantidade').AsInteger;
      R.PrecoUnitario := Q.FieldByName('PrecoUnitario').AsCurrency;
      R.Total := Q.FieldByName('Total').AsCurrency;
      ALista.Add(R);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

function TPedidoItemRepository.CalcularTotalPedido(const APedidoId: Integer): Currency;
var
  Q: TUniQuery;
begin
  Result := 0;
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text := 'SELECT ISNULL(SUM(Total),0) AS T FROM PedidoItens WHERE PedidoId = :Pid';
    Q.ParamByName('Pid').AsInteger := APedidoId;
    Q.Open;
    if not Q.Eof then
      Result := Q.Fields[0].AsCurrency;
  finally
    Q.Free;
  end;
end;

procedure TPedidoItemRepository.CarregarItensQuery(AQuery: TUniQuery; const APedidoId: Integer);
begin
  AQuery.Close;
  AQuery.Connection := FConnection;
  AQuery.SQL.Text :=
    'SELECT i.Id, p.Nome AS Nome, i.PrecoUnitario AS Preco, p.Estoque AS Estoque ' +
    'FROM PedidoItens i INNER JOIN Produtos p ON p.Id = i.ProdutoId WHERE i.PedidoId = :Pid ORDER BY i.Id';
  AQuery.ParamByName('Pid').AsInteger := APedidoId;
  AQuery.Open;
end;

end.

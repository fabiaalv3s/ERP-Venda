unit uPedidoRepository;

interface

uses
  Uni, uModelPedido;

type
  TPedidoRepository = class
  private
    FConnection: TUniConnection;
  public
    constructor Create(AConnection: TUniConnection);
    function InserirRascunho(const AClienteId: Integer): Integer;
    procedure AtualizarTotalEStatus(const APedidoId: Integer; const ATotal: Currency;
      const AStatus: string);
    function ObterPedido(const APedidoId: Integer): TPedido;
    procedure AtualizarEnderecoEntrega(const APedidoId: Integer; const ACep, ALogradouro, ABairro,
      ACidade, AUF: string);
    procedure CarregarLista(AQuery: TUniQuery);
  end;

implementation

uses
  System.SysUtils;

constructor TPedidoRepository.Create(AConnection: TUniConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

function TPedidoRepository.InserirRascunho(const AClienteId: Integer): Integer;
var
  Q: TUniQuery;
begin
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'INSERT INTO Pedidos (ClienteId, [Data], Status, Total, Cep, Logradouro, Bairro, Cidade, UF)' +
      'OUTPUT INSERTED.Id VALUES (:ClienteId, SYSUTCDATETIME(), :Status, 0, :Cep, :Logradouro, :Bairro, :Cidade, :UF)';
    Q.ParamByName('ClienteId').AsInteger := AClienteId;
    Q.ParamByName('Status').AsString := STATUS_RASCUNHO;
    Q.ParamByName('Cep').AsString := '';
    Q.ParamByName('Logradouro').AsString := '';
    Q.ParamByName('Bairro').AsString := '';
    Q.ParamByName('Cidade').AsString := '';
    Q.ParamByName('UF').AsString := '';
    Q.Open;
    Result := Q.FieldByName('Id').AsInteger;
  finally
    Q.Free;
  end;
end;

procedure TPedidoRepository.AtualizarTotalEStatus(const APedidoId: Integer; const ATotal: Currency;
  const AStatus: string);
var
  Q: TUniQuery;
begin
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'UPDATE Pedidos SET Total = :Total, Status = :Status WHERE Id = :Id';
    Q.ParamByName('Total').AsCurrency := ATotal;
    Q.ParamByName('Status').AsString := AStatus;
    Q.ParamByName('Id').AsInteger := APedidoId;
    Q.Execute;
  finally
    Q.Free;
  end;
end;

function TPedidoRepository.ObterPedido(const APedidoId: Integer): TPedido;
var
  Q: TUniQuery;
begin
  FillChar(Result, SizeOf(Result), 0);
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'SELECT Id, ClienteId, [Data] AS PedidoData, Status, Total, Cep, Logradouro, Bairro, Cidade, UF ' +
      'FROM Pedidos WHERE Id = :Id';
    Q.ParamByName('Id').AsInteger := APedidoId;
    Q.Open;
    if not Q.Eof then
    begin
      Result.Id := Q.FieldByName('Id').AsInteger;
      Result.ClienteId := Q.FieldByName('ClienteId').AsInteger;
      Result.DataPedido := Q.FieldByName('PedidoData').AsDateTime;
      Result.Status := Q.FieldByName('Status').AsString;
      Result.Total := Q.FieldByName('Total').AsCurrency;
      Result.Cep := Q.FieldByName('Cep').AsString;
      Result.Logradouro := Q.FieldByName('Logradouro').AsString;
      Result.Bairro := Q.FieldByName('Bairro').AsString;
      Result.Cidade := Q.FieldByName('Cidade').AsString;
      Result.UF := Q.FieldByName('UF').AsString;
    end;
  finally
    Q.Free;
  end;
end;

procedure TPedidoRepository.AtualizarEnderecoEntrega(const APedidoId: Integer; const ACep, ALogradouro,
  ABairro, ACidade, AUF: string);
var
  Q: TUniQuery;
begin
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'UPDATE Pedidos SET Cep = :Cep, Logradouro = :Logradouro, Bairro = :Bairro, Cidade = :Cidade, UF = :UF ' +
      'WHERE Id = :Id';
    Q.ParamByName('Cep').AsString := ACep;
    Q.ParamByName('Logradouro').AsString := ALogradouro;
    Q.ParamByName('Bairro').AsString := ABairro;
    Q.ParamByName('Cidade').AsString := ACidade;
    Q.ParamByName('UF').AsString := AUF;
    Q.ParamByName('Id').AsInteger := APedidoId;
    Q.Execute;
  finally
    Q.Free;
  end;
end;

procedure TPedidoRepository.CarregarLista(AQuery: TUniQuery);
begin
  AQuery.Close;
  AQuery.Connection := FConnection;
  AQuery.SQL.Text :=
    'SELECT p.Id, p.ClienteId, c.Nome AS ClienteNome, p.[Data] AS Data, p.Status, p.Total, ' +
    'p.Cep, p.Logradouro, p.Bairro, p.Cidade, p.UF ' +
    'FROM Pedidos p INNER JOIN Clientes c ON c.Id = p.ClienteId ORDER BY p.Id DESC';
  AQuery.Open;
end;

end.

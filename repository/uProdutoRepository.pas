unit uProdutoRepository;

interface

uses
  Uni, uModelProduto;

type
  TProdutoRepository = class
  private
    FConnection: TUniConnection;
  public
    constructor Create(AConnection: TUniConnection);
    procedure CarregarComEstoque(AQuery: TUniQuery);
    function ObterPorId(const AId: Integer): TProduto;
    function ObterEstoque(const AProdutoId: Integer): Integer;
    procedure BaixarEstoque(const AProdutoId, AQuantidade: Integer);
  end;

implementation

uses
  System.SysUtils;

constructor TProdutoRepository.Create(AConnection: TUniConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

procedure TProdutoRepository.CarregarComEstoque(AQuery: TUniQuery);
begin
  AQuery.Close;
  AQuery.Connection := FConnection;
  AQuery.SQL.Text :=
    'SELECT Id, Nome, Preco, Estoque FROM Produtos WHERE Estoque > 0 ORDER BY Nome';
  AQuery.Open;
end;

function TProdutoRepository.ObterPorId(const AId: Integer): TProduto;
var
  Q: TUniQuery;
begin
  FillChar(Result, SizeOf(Result), 0);
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text := 'SELECT Id, Nome, Preco, Estoque FROM Produtos WHERE Id = :Id';
    Q.ParamByName('Id').AsInteger := AId;
    Q.Open;
    if not Q.Eof then
    begin
      Result.Id := Q.FieldByName('Id').AsInteger;
      Result.Nome := Q.FieldByName('Nome').AsString;
      Result.Preco := Q.FieldByName('Preco').AsCurrency;
      Result.Estoque := Q.FieldByName('Estoque').AsInteger;
    end;
  finally
    Q.Free;
  end;
end;

function TProdutoRepository.ObterEstoque(const AProdutoId: Integer): Integer;
var
  Q: TUniQuery;
begin
  Result := 0;
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text := 'SELECT Estoque FROM Produtos WHERE Id = :Id';
    Q.ParamByName('Id').AsInteger := AProdutoId;
    Q.Open;
    if not Q.Eof then
      Result := Q.Fields[0].AsInteger;
  finally
    Q.Free;
  end;
end;

procedure TProdutoRepository.BaixarEstoque(const AProdutoId, AQuantidade: Integer);
var
  Q: TUniQuery;
begin
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text :=
      'UPDATE Produtos SET Estoque = Estoque - :Qtd WHERE Id = :Id AND Estoque >= :Qtd';
    Q.ParamByName('Qtd').AsInteger := AQuantidade;
    Q.ParamByName('Id').AsInteger := AProdutoId;
    Q.Execute;
    if Q.RowsAffected = 0 then
      raise Exception.Create('Falha ao baixar estoque do produto ' + IntToStr(AProdutoId));
  finally
    Q.Free;
  end;
end;

end.

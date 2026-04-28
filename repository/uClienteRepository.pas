unit uClienteRepository;

interface

uses
  Uni, uModelCliente;

type
  TClienteRepository = class
  private
    FConnection: TUniConnection;
  public
    constructor Create(AConnection: TUniConnection);
    procedure CarregarLista(AQuery: TUniQuery);
    function ObterPorId(const AId: Integer): TCliente;
    procedure CarregarPorNome(AQuery: TUniQuery; const AParteNome: string);
  end;

implementation

uses
  System.SysUtils;

constructor TClienteRepository.Create(AConnection: TUniConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

procedure TClienteRepository.CarregarLista(AQuery: TUniQuery);
begin
  AQuery.Close;
  AQuery.Connection := FConnection;
  AQuery.SQL.Text :=
    'SELECT Id, Nome FROM Clientes ORDER BY Nome';
  AQuery.Open;
end;

function TClienteRepository.ObterPorId(const AId: Integer): TCliente;
var
  Q: TUniQuery;
begin
  FillChar(Result, SizeOf(Result), 0);
  Q := TUniQuery.Create(nil);
  try
    Q.Connection := FConnection;
    Q.SQL.Text := 'SELECT Id, Nome FROM Clientes WHERE Id = :Id';
    Q.ParamByName('Id').AsInteger := AId;
    Q.Open;
    if not Q.Eof then
    begin
      Result.Id := Q.FieldByName('Id').AsInteger;
      Result.Nome := Q.FieldByName('Nome').AsString;
    end;
  finally
    Q.Free;
  end;
end;

procedure TClienteRepository.CarregarPorNome(AQuery: TUniQuery; const AParteNome: string);
begin
  AQuery.Close;
  AQuery.Connection := FConnection;
  AQuery.SQL.Text :=
    'SELECT Id, Nome FROM Clientes WHERE Nome LIKE :N ORDER BY Nome';
  AQuery.ParamByName('N').AsString := '%' + AParteNome + '%';
  AQuery.Open;
end;

end.

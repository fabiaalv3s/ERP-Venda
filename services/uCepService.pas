unit uCepService;

interface

uses
  System.SysUtils;

type
  TCepConsulta = record
    Cep: string;
    Logradouro: string;
    Bairro: string;
    Cidade: string;
    UF: string;
    Encontrado: Boolean;
    Mensagem: string;
  end;

  TCepService = class
  public
    class function BuscarCEPDetalhado(const ACEP: string): TCepConsulta;
    class function ConsultaParaTexto(const AConsulta: TCepConsulta): string;
    class function BuscarCEP(const ACEP: string): string;
  end;

implementation

uses
  System.Net.HttpClient,
  System.Net.URLClient,
  System.Net.HttpClientComponent,
  System.JSON,
  uLogger;

function SomenteDigitos(const S: string): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    if CharInSet(S[I], ['0'..'9']) then
      Result := Result + S[I];
end;

function JsonStr(Obj: TJSONObject; const Nome: string): string;
var
  V: TJSONValue;
begin
  Result := '';
  if Obj = nil then
    Exit;

  V := Obj.Values[Nome];
  if V <> nil then
    Result := V.Value;
end;

function JsonErroTrue(Obj: TJSONObject): Boolean;
var
  V: TJSONValue;
begin
  Result := False;

  if Obj = nil then
    Exit;

  V := Obj.Values['erro'];
  if V <> nil then
    Result := (V is TJSONTrue);
end;

class function TCepService.ConsultaParaTexto(const AConsulta: TCepConsulta): string;
begin
  if not AConsulta.Encontrado then
    Result := AConsulta.Mensagem
  else
  begin
    Result := Trim(Format('%s, %s - %s/%s',
      [AConsulta.Logradouro, AConsulta.Bairro, AConsulta.Cidade, AConsulta.UF]));
    if Result = ', - /' then
      Result := 'CEP encontrado, mas sem dados completos.';
  end;
end;

class function TCepService.BuscarCEPDetalhado(const ACEP: string): TCepConsulta;
var
  Http: TNetHTTPClient;
  Resp: IHTTPResponse;
  CepDigits: string;
  URL: string;
  Val: TJSONValue;
  Obj: TJSONObject;
begin
  Result.Cep := '';
  Result.Logradouro := '';
  Result.Bairro := '';
  Result.Cidade := '';
  Result.UF := '';
  Result.Encontrado := False;
  Result.Mensagem := '';

  CepDigits := SomenteDigitos(ACEP);
  if Length(CepDigits) <> 8 then
    raise Exception.Create('CEP deve conter 8 dígitos.');

  Result.Cep := CepDigits;
  URL := Format('https://viacep.com.br/ws/%s/json/', [CepDigits]);

  Http := TNetHTTPClient.Create(nil);
  try
    Http.ConnectionTimeout := 8000;
    Http.ResponseTimeout := 8000;

    try
      Resp := Http.Get(URL);
    except
      on E: Exception do
      begin
        TLogger.Log('Erro HTTP ao buscar CEP: ' + E.Message);
        raise;
      end;
    end;

    if Resp.StatusCode <> 200 then
      raise Exception.CreateFmt('ViaCEP retornou HTTP %d.', [Resp.StatusCode]);

    Val := TJSONObject.ParseJSONValue(Resp.ContentAsString);
    if Val = nil then
      raise Exception.Create('Resposta JSON inválida.');

    try
      if not (Val is TJSONObject) then
        raise Exception.Create('Formato JSON inesperado.');

      Obj := TJSONObject(Val);

      if JsonErroTrue(Obj) then
      begin
        Result.Mensagem := 'CEP não encontrado.';
        Exit;
      end;

      Result.Logradouro := JsonStr(Obj, 'logradouro');
      Result.Bairro := JsonStr(Obj, 'bairro');
      Result.Cidade := JsonStr(Obj, 'localidade');
      Result.UF := JsonStr(Obj, 'uf');
      Result.Encontrado := True;
      Result.Mensagem := '';
    finally
      Val.Free;
    end;

  finally
    Http.Free;
  end;
end;

class function TCepService.BuscarCEP(const ACEP: string): string;
begin
  Result := ConsultaParaTexto(BuscarCEPDetalhado(ACEP));
end;

end.

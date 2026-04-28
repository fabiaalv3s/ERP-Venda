unit uDmConexao;

interface

uses
  System.SysUtils, System.Classes, Uni, UniProvider, Data.DB,
  DBAccess, SQLServerUniProvider;

type
  TDmConexao = class(TDataModule)
    UniConnection: TUniConnection;
    procedure DataModuleCreate(Sender: TObject);
  private
  public
    { Public declarations }
  end;

var
  DmConexao: TDmConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDmConexao.DataModuleCreate(Sender: TObject);
begin
  UniConnection.ProviderName := 'SQL Server';
  UniConnection.Server := 'localhost';
  UniConnection.Database := 'ERPVendas';
  UniConnection.Username := 'sa';
  UniConnection.Password := '';
  UniConnection.Connect;
end;

end.

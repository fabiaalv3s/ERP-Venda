unit uFrmListaPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.DBGrids, Vcl.ExtCtrls, Data.DB, Uni, uPedidoService, MemDS, DBAccess,
  Vcl.Grids, Vcl.Buttons;

type
  TFrmListaPedidos = class(TForm)
    PanelBottom: TPanel;
    dbgLista: TDBGrid;
    dsLista: TDataSource;
    qryLista: TUniQuery;
    dlgSave: TSaveDialog;
    qryListaId: TIntegerField;
    qryListaClienteId: TIntegerField;
    qryListaData: TDateTimeField;
    qryListaStatus: TStringField;
    qryListaTotal: TFloatField;
    qryListaCep: TStringField;
    qryListaLogradouro: TStringField;
    qryListaBairro: TStringField;
    qryListaCidade: TStringField;
    qryListaUF: TStringField;
    btnExportar: TBitBtn;
    Label1: TLabel;
    qryListaClienteNome: TWideStringField;
    procedure FormShow(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure dbgListaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FPedidoService: TPedidoService;
    FPedidoRetorno: Integer;
  public
    class function Execute(APedidoService: TPedidoService): Integer;
  end;

implementation

uses
  uDmConexao,
  uExcelExport;

{$R *.dfm}

procedure TFrmListaPedidos.dbgListaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key <> VK_RETURN then
    Exit;
  if not qryLista.Active or qryLista.IsEmpty then
    Exit;
  FPedidoRetorno := qryLista.FieldByName('Id').AsInteger;
  Key := 0;
  ModalResult := mrOk;
end;

class function TFrmListaPedidos.Execute(APedidoService: TPedidoService): Integer;
var
  FrmListaPedidos: TFrmListaPedidos;
begin
  Result := 0;
  FrmListaPedidos := TFrmListaPedidos.Create(Application);
  try
    FrmListaPedidos.FPedidoService := APedidoService;
    FrmListaPedidos.FPedidoRetorno := 0;
    if FrmListaPedidos.ShowModal = mrOk then
      Result := FrmListaPedidos.FPedidoRetorno;
  finally
    FrmListaPedidos.Free;
  end;
end;

procedure TFrmListaPedidos.FormShow(Sender: TObject);
begin
  qryLista.Connection := DmConexao.UniConnection;
  dsLista.DataSet := qryLista;
  dbgLista.DataSource := dsLista;
  FPedidoService.CarregarListaPedidos(qryLista);
end;

procedure TFrmListaPedidos.btnExportarClick(Sender: TObject);
begin
  dlgSave.Filter := 'CSV (*.csv)|*.csv';
  dlgSave.DefaultExt := 'csv';
  if not dlgSave.Execute then
    Exit;
  TExcelExport.ExportToCSV(qryLista, dlgSave.FileName);
  ShowMessage('Arquivo gerado: ' + dlgSave.FileName);
end;

end.

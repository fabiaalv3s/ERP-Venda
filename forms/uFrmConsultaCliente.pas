unit uFrmConsultaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.DBGrids, Vcl.ExtCtrls, Data.DB, Uni, uPedidoService, MemDS, DBAccess,
  Vcl.Grids, Vcl.Buttons;

type
  TFrmConsultaCliente = class(TForm)
    PanelTop: TPanel;
    edtNome: TEdit;
    Label1: TLabel;
    dbgClientes: TDBGrid;
    dsCli: TDataSource;
    qryCli: TUniQuery;
    qryCliId: TIntegerField;
    qryCliNome: TWideStringField;
    btnBuscar: TBitBtn;
    Label2: TLabel;
    procedure btnBuscarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgClientesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbgClientesDblClick(Sender: TObject);
    procedure edtNomeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FPedidoService: TPedidoService;
    FClienteIdRetorno: Integer;
    FClienteNomeRetorno: string;
    procedure SelecionarClienteAtual;
  public
    class function Execute(APedidoService: TPedidoService; const AFiltroInicialNome: string;
      out AClienteId: Integer; out AClienteNome: string): Boolean;
  end;

implementation

uses
  uDmConexao;

{$R *.dfm}

class function TFrmConsultaCliente.Execute(APedidoService: TPedidoService; const AFiltroInicialNome: string;
  out AClienteId: Integer; out AClienteNome: string): Boolean;
var
  Frm: TFrmConsultaCliente;
begin
  Result := False;
  AClienteId := 0;
  AClienteNome := '';
  Frm := TFrmConsultaCliente.Create(Application);
  try
    Frm.FPedidoService := APedidoService;
    Frm.FClienteIdRetorno := 0;
    Frm.FClienteNomeRetorno := '';
    Frm.edtNome.Text := AFiltroInicialNome;
    if Frm.ShowModal = mrOk then
    begin
      AClienteId := Frm.FClienteIdRetorno;
      AClienteNome := Frm.FClienteNomeRetorno;
      Result := True;
    end;
  finally
    Frm.Free;
  end;
end;

procedure TFrmConsultaCliente.FormShow(Sender: TObject);
begin
  qryCli.Connection := DmConexao.UniConnection;
  dsCli.DataSet := qryCli;
  dbgClientes.DataSource := dsCli;
  dbgClientes.OnKeyDown := dbgClientesKeyDown;
  dbgClientes.OnDblClick := dbgClientesDblClick;
end;

procedure TFrmConsultaCliente.SelecionarClienteAtual;
begin
  if not qryCli.Active or qryCli.IsEmpty then
  begin
    ShowMessage('Nenhum cliente na lista. Use Buscar e selecione um registro.');
    Exit;
  end;
  FClienteIdRetorno := qryCli.FieldByName('Id').AsInteger;
  FClienteNomeRetorno := qryCli.FieldByName('Nome').AsString;
  ModalResult := mrOk;
end;

procedure TFrmConsultaCliente.dbgClientesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key <> VK_RETURN then
    Exit;
  Key := 0;
  SelecionarClienteAtual;
end;

procedure TFrmConsultaCliente.edtNomeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key <> VK_RETURN then
    Exit;

  Key := 0;

  FPedidoService.ConsultarClientesPorNome(Trim(edtNome.Text), qryCli);

  if qryCli.Active and not qryCli.IsEmpty then
  begin
    qryCli.First;
    dbgClientes.SetFocus;
  end;
end;

procedure TFrmConsultaCliente.dbgClientesDblClick(Sender: TObject);
begin
  SelecionarClienteAtual;
end;

procedure TFrmConsultaCliente.btnBuscarClick(Sender: TObject);
begin
  FPedidoService.ConsultarClientesPorNome(Trim(edtNome.Text), qryCli);
end;

end.

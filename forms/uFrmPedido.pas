unit uFrmPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.DBGrids, Data.DB, Uni, uPedidoService, MemDS, DBAccess, Vcl.Grids,
  Vcl.Buttons;

type
  TFrmPedido = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    lblPedidoId: TLabel;
    lblCliente: TLabel;
    dsItens: TDataSource;
    qryItens: TUniQuery;
    PanelCep: TPanel;
    LabelCep: TLabel;
    edtCep: TEdit;
    memoCep: TMemo;
    qryItensId: TIntegerField;
    qryItensNome: TWideStringField;
    qryItensPreco: TFloatField;
    qryItensEstoque: TIntegerField;
    Label4: TLabel;
    btnConsultaCliente: TBitBtn;
    btnFinalizar: TBitBtn;
    btnNovoPedido: TBitBtn;
    btnListarPedidos: TBitBtn;
    btnAdicionarItem: TBitBtn;
    lblTotal: TLabel;
    label6: TLabel;
    btnBuscarCep: TBitBtn;
    btnAdicionarCep: TBitBtn;
    dbgItens: TDBGrid;
    edtCliente: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnNovoPedidoClick(Sender: TObject);
    procedure btnAdicionarItemClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure btnListarPedidosClick(Sender: TObject);
    procedure btnBuscarCepClick(Sender: TObject);
    procedure btnConsultaClienteClick(Sender: TObject);
    procedure btnAdicionarCepClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCepKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FPedidoService: TPedidoService;
    FPedidoAtualId: Integer;
    FClienteSelecionadoId: Integer;
    FModoEscolherCliente: Boolean;
    procedure RecarregarItensETotal;
    procedure AtualizarBloqueioCliente;
    procedure AtualizarEstadoBotoes;
    procedure AplicarPedidoSelecionado(const APedidoId: Integer);
    procedure AbrirConsultaESelecionarCliente;
  public
  end;

var
  FrmPedido: TFrmPedido;

implementation

uses
  uDmConexao,
  uFrmSelecionarProduto,
  uFrmListaPedidos,
  uFrmConsultaCliente,
  uCepService,
  uModelPedido,
  uModelCliente;

{$R *.dfm}

procedure TFrmPedido.FormCreate(Sender: TObject);
begin
  FPedidoService := TPedidoService.Create(DmConexao.UniConnection);
  qryItens.Connection := DmConexao.UniConnection;
  dsItens.DataSet := qryItens;
  dbgItens.DataSource := dsItens;
  FPedidoAtualId := 0;
  FClienteSelecionadoId := 0;
  FModoEscolherCliente := False;
  AtualizarEstadoBotoes;
end;


procedure TFrmPedido.FormDestroy(Sender: TObject);
begin
  FPedidoService.Free;
end;

procedure TFrmPedido.RecarregarItensETotal;
var
  P: TPedido;
begin
  if FPedidoAtualId <= 0 then
  begin
    qryItens.Close;
    lblPedidoId.Caption := '0';
    lblTotal.Caption := '0,00';
    Exit;
  end;
  lblPedidoId.Caption := IntToStr(FPedidoAtualId);
  FPedidoService.CarregarItensPedido(FPedidoAtualId, qryItens);
  P := FPedidoService.ObterPedido(FPedidoAtualId);
  lblTotal.Caption := FormatFloat('#,##0.00', P.Total);
end;

procedure TFrmPedido.AtualizarBloqueioCliente;
begin
  if FModoEscolherCliente then
  begin
    edtCliente.Enabled := True;
    edtCliente.TabStop := True;
    btnConsultaCliente.Enabled := True;
  end
  else
  begin
    edtCliente.Enabled := False;
    edtCliente.TabStop := False;
    btnConsultaCliente.Enabled := False;
  end;
end;

procedure TFrmPedido.AtualizarEstadoBotoes;
var
  Finalizado: Boolean;
  P: TPedido;
begin
  btnNovoPedido.Enabled := True;
  if FPedidoAtualId <= 0 then
  begin
    btnAdicionarItem.Enabled := False;
    btnFinalizar.Enabled := False;
    btnAdicionarCep.Enabled := False;
    AtualizarBloqueioCliente;
    Exit;
  end;
  P := FPedidoService.ObterPedido(FPedidoAtualId);
  Finalizado := SameText(P.Status, STATUS_FINALIZADO);
  btnAdicionarItem.Enabled := not Finalizado;
  btnFinalizar.Enabled := not Finalizado;
  btnAdicionarCep.Enabled := not Finalizado;
  AtualizarBloqueioCliente;
end;

procedure TFrmPedido.btnNovoPedidoClick(Sender: TObject);
begin
  FModoEscolherCliente := True;
  FPedidoAtualId := 0;
  FClienteSelecionadoId := 0;
  edtCliente.Clear;
  edtCep.Clear;
  memoCep.Clear;
  RecarregarItensETotal;
  AtualizarEstadoBotoes;
  edtCliente.SetFocus;
end;

procedure TFrmPedido.AbrirConsultaESelecionarCliente;
var
  CId: Integer;
  CNome: string;
begin
  if not FModoEscolherCliente then
    Exit;

  if not TFrmConsultaCliente.Execute(FPedidoService, Trim(edtCliente.Text), CId, CNome) then
    Exit;

  FClienteSelecionadoId := CId;
  edtCliente.Text := CNome;
  try
    FPedidoAtualId := FPedidoService.CriarPedidoRascunho(FClienteSelecionadoId);
    FModoEscolherCliente := False;
    RecarregarItensETotal;
    AtualizarEstadoBotoes;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TFrmPedido.edtCepKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key <> VK_RETURN then
    Exit;

  Key := 0;
  btnBuscarCepClick(btnBuscarCep);
end;

procedure TFrmPedido.edtClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key <> VK_RETURN then
    Exit;
  if not FModoEscolherCliente then
    Exit;
  Key := 0;
  AbrirConsultaESelecionarCliente;

  edtCep.SetFocus;
end;

procedure TFrmPedido.btnAdicionarCepClick(Sender: TObject);
var
  Consulta: TCepConsulta;
begin
  if FPedidoAtualId <= 0 then
  begin
    ShowMessage('Crie um pedido primeiro.');
    Exit;
  end;
  try
    Consulta := TCepService.BuscarCEPDetalhado(Trim(edtCep.Text));
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Exit;
    end;
  end;
  if not Consulta.Encontrado then
  begin
    ShowMessage(Consulta.Mensagem);
    Exit;
  end;
  try
    FPedidoService.SalvarEnderecoPedido(FPedidoAtualId, Consulta.Cep, Consulta.Logradouro, Consulta.Bairro,
      Consulta.Cidade, Consulta.UF);
    memoCep.Text := TCepService.ConsultaParaTexto(Consulta);
    ShowMessage('Endereço salvo no pedido.');
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TFrmPedido.btnAdicionarItemClick(Sender: TObject);
begin
  if FPedidoAtualId <= 0 then
  begin
    ShowMessage('Crie um pedido primeiro.');
    Exit;
  end;

  if TFrmSelecionaProduto.Execute(FPedidoService, FPedidoAtualId) then
  begin
    RecarregarItensETotal;
    AtualizarEstadoBotoes;
  end;
end;

procedure TFrmPedido.btnFinalizarClick(Sender: TObject);
begin
  if FPedidoAtualId <= 0 then
    Exit;
  if MessageDlg('Finalizar este pedido?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  try
    FPedidoService.FinalizarPedido(FPedidoAtualId);
    FModoEscolherCliente := False;
    RecarregarItensETotal;
    AtualizarEstadoBotoes;
    ShowMessage('Pedido finalizado.');
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TFrmPedido.AplicarPedidoSelecionado(const APedidoId: Integer);
var
  P: TPedido;
  Cli: TCliente;
  Consulta: TCepConsulta;
  TemEndereco: Boolean;
begin
  P := FPedidoService.ObterPedido(APedidoId);
  if P.Id = 0 then
  begin
    ShowMessage('Pedido não encontrado.');
    Exit;
  end;
  FPedidoAtualId := APedidoId;
  FModoEscolherCliente := False;
  Cli := FPedidoService.ObterCliente(P.ClienteId);
  FClienteSelecionadoId := Cli.Id;
  edtCliente.Text := Cli.Nome;
  edtCep.Text := Trim(P.Cep);
  TemEndereco := (Trim(P.Logradouro) <> '') or (Trim(P.Bairro) <> '') or (Trim(P.Cidade) <> '') or
    (Trim(P.UF) <> '') or (Trim(P.Cep) <> '');
  if not TemEndereco then
    memoCep.Clear
  else
  begin
    Consulta.Cep := Trim(P.Cep);
    Consulta.Logradouro := P.Logradouro;
    Consulta.Bairro := P.Bairro;
    Consulta.Cidade := P.Cidade;
    Consulta.UF := P.UF;
    Consulta.Encontrado := True;
    Consulta.Mensagem := '';
    memoCep.Text := TCepService.ConsultaParaTexto(Consulta);
  end;
  RecarregarItensETotal;
  AtualizarEstadoBotoes;
end;

procedure TFrmPedido.btnListarPedidosClick(Sender: TObject);
var
  LId: Integer;
begin
  LId := TFrmListaPedidos.Execute(FPedidoService);
  if LId > 0 then
    AplicarPedidoSelecionado(LId);
end;

procedure TFrmPedido.btnBuscarCepClick(Sender: TObject);
begin
  try
    memoCep.Text := TCepService.BuscarCEP(Trim(edtCep.Text));
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TFrmPedido.btnConsultaClienteClick(Sender: TObject);
begin
  AbrirConsultaESelecionarCliente;
end;

end.

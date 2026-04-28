unit uFrmSelecionarProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.DBGrids, Data.DB, Uni, uPedidoService, MemDS,
  DBAccess, Vcl.Samples.Spin, Vcl.Grids, Vcl.Buttons;

type
  TFrmSelecionaProduto = class(TForm)
    Panel10: TPanel;
    dbgProdutos: TDBGrid;
    dsProd: TDataSource;
    qryProd: TUniQuery;
    Label10: TLabel;
    seQuantidade: TSpinEdit;
    qryProdId: TIntegerField;
    qryProdNome: TWideStringField;
    qryProdPreco: TFloatField;
    qryProdEstoque: TIntegerField;
    btnOK: TBitBtn;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  private
    FPedidoService: TPedidoService;
    FPedidoId: Integer;
  public
    class function Execute(APedidoService: TPedidoService; APedidoId: Integer): Boolean;
  end;

implementation

uses
  uDmConexao;

{$R *.dfm}

class function TFrmSelecionaProduto.Execute(APedidoService: TPedidoService;
  APedidoId: Integer): Boolean;
var
  FrmSelecionaProduto: TFrmSelecionaProduto;
begin
  FrmSelecionaProduto := TFrmSelecionaProduto.Create(Application);
  try
    FrmSelecionaProduto.FPedidoService := APedidoService;
    FrmSelecionaProduto.FPedidoId := APedidoId;
    Result := FrmSelecionaProduto.ShowModal = mrOk;
  finally
    FrmSelecionaProduto.Free;
  end;
end;

procedure TFrmSelecionaProduto.FormShow(Sender: TObject);
begin
  qryProd.Connection := DmConexao.UniConnection;
  dsProd.DataSet := qryProd;
  dbgProdutos.DataSource := dsProd;
  FPedidoService.CarregarProdutosComEstoque(qryProd);
  seQuantidade.Value := 1;
end;

procedure TFrmSelecionaProduto.btnOkClick(Sender: TObject);
var
  ProdutoId: Integer;
  Qtd: Integer;
begin
  if qryProd.IsEmpty then
  begin
    ShowMessage('Nenhum produto disponível.');
    Exit;
  end;

  ProdutoId := qryProd.FieldByName('Id').AsInteger;
  Qtd := seQuantidade.Value;

  if Qtd <= 0 then
  begin
    ShowMessage('Informe a quantidade.');
    Exit;
  end;

  try
    FPedidoService.AdicionarItem(FPedidoId, ProdutoId, Qtd);
    ModalResult := mrOk;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

end.

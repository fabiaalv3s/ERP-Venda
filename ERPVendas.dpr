program ERPVendas;

uses
  Vcl.Forms,
  uFrmPedido in 'forms\uFrmPedido.pas' {FrmPedido},
  uDmConexao in 'datamodule\uDmConexao.pas' {DmConexao: TDataModule},
  uFrmSelecionarProduto in 'forms\uFrmSelecionarProduto.pas' {FrmSelecionaProduto},
  uFrmConsultaCliente in 'forms\uFrmConsultaCliente.pas' {FrmConsultaCliente},
  uFrmListaPedidos in 'forms\uFrmListaPedidos.pas' {FrmListaPedidos},
  uModelCliente in 'model\uModelCliente.pas',
  uModelPedido in 'model\uModelPedido.pas',
  uModelPedidoItem in 'model\uModelPedidoItem.pas',
  uModelProduto in 'model\uModelProduto.pas',
  uClienteRepository in 'repository\uClienteRepository.pas',
  uPedidoItemRepository in 'repository\uPedidoItemRepository.pas',
  uPedidoRepository in 'repository\uPedidoRepository.pas',
  uProdutoRepository in 'repository\uProdutoRepository.pas',
  uCepService in 'services\uCepService.pas',
  uPedidoService in 'services\uPedidoService.pas',
  uExcelExport in 'utils\uExcelExport.pas',
  uLogger in 'utils\uLogger.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDmConexao, DmConexao);
  Application.CreateForm(TFrmPedido, FrmPedido);
  Application.Title := 'ERP Vendas - Pedidos';
//  Application.CreateForm(TFrmSelecionaProduto, FrmSelecionaProduto);
//  Application.CreateForm(TFrmConsultaCliente, FrmConsultaCliente);
//  Application.CreateForm(TFrmListaPedidos, FrmListaPedidos);
  Application.Run;
end.

unit uModelPedidoItem;

interface

type
  TPedidoItem = record
    Id: Integer;
    PedidoId: Integer;
    ProdutoId: Integer;
    Quantidade: Integer;
    PrecoUnitario: Currency;
    Total: Currency;
  end;

  TPedidoItemLista = record
    ItemId: Integer;
    ProdutoId: Integer;
    ProdutoNome: string;
    Quantidade: Integer;
    PrecoUnitario: Currency;
    Total: Currency;
  end;

implementation

end.

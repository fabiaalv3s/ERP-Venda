object FrmSelecionaProduto: TFrmSelecionaProduto
  Left = 0
  Top = 0
  Caption = 'Selecionar Produto'
  ClientHeight = 371
  ClientWidth = 576
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Arial'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 18
  object Panel10: TPanel
    Left = 0
    Top = 0
    Width = 576
    Height = 371
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object Label10: TLabel
      Left = 8
      Top = 334
      Width = 81
      Height = 18
      Caption = 'Quantidade'
    end
    object Label1: TLabel
      Left = 8
      Top = 30
      Width = 192
      Height = 23
      Caption = 'Selecione um Produto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object dbgProdutos: TDBGrid
      Left = 0
      Top = 80
      Width = 576
      Height = 225
      DataSource = dsProd
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'Arial'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'Id'
          Title.Alignment = taRightJustify
          Title.Caption = 'C'#243'd.'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = 'Arial'
          Title.Font.Style = [fsBold]
          Width = 66
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Nome'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = 'Arial'
          Title.Font.Style = [fsBold]
          Width = 251
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Preco'
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = 'Arial'
          Title.Font.Style = [fsBold]
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Estoque'
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = 'Arial'
          Title.Font.Style = [fsBold]
          Visible = True
        end>
    end
    object seQuantidade: TSpinEdit
      Left = 112
      Top = 330
      Width = 81
      Height = 28
      MaxValue = 999999
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object btnOK: TBitBtn
      AlignWithMargins = True
      Left = 440
      Top = 329
      Width = 121
      Height = 30
      Margins.Left = 8
      Margins.Top = 2
      Margins.Right = 4
      Margins.Bottom = 0
      Caption = 'Concluir'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FB00FFFB00FF
        FB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00
        FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6E288F6EFB
        00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF
        FB00FFFB00FF288F6E47F6CB47F6CB288F6EFB00FFFB00FFFB00FFFB00FFFB00
        FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6E20EAB820EAB820EAB820
        EAB8288F6EFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF
        288F6E04E0AA04E0AA04E0AA04E0AA04E0AA04E0AA288F6EFB00FFFB00FFFB00
        FFFB00FFFB00FFFB00FFFB00FF288F6E02E0A902E0A902E0A99AF3DD9AF3DD02
        E0A902E0A902E0A9288F6EFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6E
        9EF4DF9EF4DF9EF4DF288F6E288F6E9EF4DF0CE3AE0CE3AE0CE3AE288F6EFB00
        FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6E288F6E288F6EFB00FFFB00FF28
        8F6EA5F6E21DE8B61DE8B61DE8B6288F6EFB00FFFB00FFFB00FFFB00FFFB00FF
        FB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6EADF9E631EFC031EFC031EF
        C0288F6EFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB
        00FFFB00FF288F6EB5FBEA45F6CA45F6CA45F6CA288F6EFB00FFFB00FFFB00FF
        FB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F6EBBFDED56FB
        D356FBD3288F6EFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB
        00FFFB00FFFB00FFFB00FF288F6EC0FFEFC0FFEF288F6EFB00FFFB00FFFB00FF
        FB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF288F
        6E288F6EFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB
        00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF
        FB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00
        FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB
        00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FFFB00FF}
      ParentFont = False
      TabOrder = 2
      OnClick = btnOkClick
    end
  end
  object qryProd: TUniQuery
    Connection = DmConexao.UniConnection
    SQL.Strings = (
      'SELECT * FROM PRODUTOS')
    Left = 472
    Top = 176
    object qryProdId: TIntegerField
      FieldName = 'Id'
      ReadOnly = True
      Required = True
    end
    object qryProdNome: TWideStringField
      FieldName = 'Nome'
      Required = True
      Size = 200
    end
    object qryProdPreco: TFloatField
      FieldName = 'Preco'
      Required = True
      DisplayFormat = '#,##0.00'
    end
    object qryProdEstoque: TIntegerField
      FieldName = 'Estoque'
      Required = True
    end
  end
  object dsProd: TDataSource
    DataSet = qryProd
    Left = 472
    Top = 120
  end
end

object FrmListaPedidos: TFrmListaPedidos
  Left = 0
  Top = 0
  Caption = 'Listagem de pedidos'
  ClientHeight = 441
  ClientWidth = 850
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 17
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 184
    Height = 28
    Caption = 'Listagem de Pedidos '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object PanelBottom: TPanel
    Left = 0
    Top = 393
    Width = 850
    Height = 48
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitLeft = -96
    ExplicitTop = 372
    ExplicitWidth = 720
    object btnExportar: TBitBtn
      Left = 675
      Top = 6
      Width = 166
      Height = 35
      Hint = 'Importar arquivo CSV'
      Caption = 'Exportar para Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C0060000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFE2E2E2676A694145444044434044434044434044434044
        43404443404443404443404443404443404443404443404443454948767978EA
        EAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6B6E6D404443626665737675737675
        7376757376757376757376757376757376757376757376757376757376757376
        755C5F5E404443757877FFFFFFFFFFFFFFFFFFFFFFFFF8F8F8414544797C7BFE
        FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFDFDFD6B6F6E454948A4BE8CA4BE8CA4BE8CA4BE8C9CB6
        843E5A28748F5CA4BE8CA4BE8CA4BE8CA4BE8CA4BE8CA4BE8CA4BE8CA4BE8CA4
        BE8CEDF2E9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9597964044433B74083B7408
        3B74083B74083B74083B74083B74083B74083B74083B74083B74083B74083B74
        083B74083B74083B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF989A9940
        44433B740889AC6BECF1E7ECF1E7ECF1E7ECF1E7ECF1E7ECF1E7ECF1E7ECF1E7
        ECF1E7ECF1E7ECF1E7ECF1E7ACC4963B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF9A9C9B4044433B740892B275FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8CDA63B7408D8E3CEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF9C9E9E4044433B740892B275FFFFFFC5D6B66290
        39629039C8D8B9FFFFFFFFFFFFBED1AE629039629039D1DEC5FFFFFFB8CDA63B
        7408D8E3CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9EA0A04044433B740892B275
        FFFFFFFFFFFF83A7633B74084B7F1CEBF1E6EAF0E5497E193B740887AA68FFFF
        FFFFFFFFB8CDA63B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA1A3A240
        44433B740892B275FFFFFFFFFFFFF7F9F45E8D353B74086C97466D97473B7408
        5F8E36F8FAF6FFFFFFFFFFFFB8CDA63B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFA3A5A44044433B740892B275FFFFFFFFFFFFFFFFFFE6EEE04A7E1A3B
        74083B7408457B15E0E9D8FFFFFFFFFFFFFFFFFFB8CDA63B7408D8E3CEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFA6A8A74044433B740892B275FFFFFFFFFFFFFFFF
        FFFFFFFFA2BD8A3B74083B740899B67EFFFFFFFFFFFFFFFFFFFFFFFFB8CDA63B
        7408D8E3CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA8AAA94044433B740892B275
        FFFFFFFFFFFFFFFFFFEAF0E54A7F1B3B74083B7408447B14DFE8D6FFFFFFFFFF
        FFFFFFFFB8CDA63B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAAACAC40
        44433B740892B275FFFFFFFFFFFFFDFDFC6D97473B74085E8D356894413B7408
        5C8B32F7F9F4FFFFFFFFFFFFB8CDA63B7408D8E3CEFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFADAEAE4044433B740892B275FFFFFFFFFFFF9FBB863B74083D750AD3
        E0C8E5ECDE447B143B74087FA55EFFFFFFFFFFFFB8CDA63B7408D8E3CEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFAFB1B04044433B740892B275FFFFFFFFFFFFCEDC
        C1CBDABDD5E1CAFFFFFFFFFFFFDCE6D2CBDABDCBDABDF8FAF6FFFFFFB8CDA63B
        7408D8E3CEF8F8F8A2A4A4777A7A7376757376755E61604044433B740892B275
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFB8CDA63B7408D7E2CD73767540444340444340444340444340444346
        4A493B740866933E9CB9829CB9829CB9829CB9829CB9829CB9829CB9829CB982
        9CB9829CB9829CB9829CB98279A0563B7408BECAB54044434044434044434044
        43404443414544BEBFBF3B74083B74083B74083B74083B74083B74083B74083B
        74083B74083B74083B74083B74083B74083B74083B74083B7408ACB8A2404443
        404443404443404443404443A4A6A5FFFFFFF3F7F0F3F7F0F3F7F0F3F7F0E3E7
        E03F473F9FA59DF3F7F0F3F7F0F3F7F0F3F7F0F3F7F0F3F7F0F3F7F0F3F7F0F3
        F7F0C7C9C7404443404443404443404443898B8BFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFEEEEEE404443A6A8A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFC8C9C8404443404443404443727574FBFBFBFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3F34044437E8180FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8C9C84044434044435F6362F3F3
        F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF62656440444363
        6666737675737675737675737675737675737675737675737675646766404443
        505453E6E7E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFE0E0E06B6F6E43474640444340444340444340444340444340444340444340
        4443404443474B4AD6D7D6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ParentFont = False
      TabOrder = 0
      OnClick = btnExportarClick
    end
  end
  object dbgLista: TDBGrid
    Left = 0
    Top = 72
    Width = 850
    Height = 321
    Align = alBottom
    DataSource = dsLista
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnKeyDown = dbgListaKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'Id'
        Title.Alignment = taRightJustify
        Title.Caption = 'C'#243'd.'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ClienteNome'
        Title.Alignment = taCenter
        Title.Caption = 'Descri'#231#227'o'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 185
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Data'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 85
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Status'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 124
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Total'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 121
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Cep'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 115
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Logradouro'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 197
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Bairro'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 351
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Cidade'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 168
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'UF'
        Title.Alignment = taCenter
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 69
        Visible = True
      end>
  end
  object dsLista: TDataSource
    DataSet = qryLista
    Left = 632
    Top = 120
  end
  object qryLista: TUniQuery
    Connection = DmConexao.UniConnection
    SQL.Strings = (
      'SELECT'
      '  p.Id,'
      '  p.ClienteId,'
      '  c.Nome AS ClienteNome,'
      '  p.[Data] AS Data,'
      '  p.Status,'
      '  p.Total,'
      '  p.Cep,'
      '  p.Logradouro,'
      '  p.Bairro,'
      '  p.Cidade,'
      '  p.UF'
      'FROM Pedidos p'
      'INNER JOIN Clientes c ON c.Id = p.ClienteId'
      'ORDER BY p.Id DESC;')
    Left = 632
    Top = 176
    object qryListaId: TIntegerField
      FieldName = 'Id'
      ReadOnly = True
      Required = True
    end
    object qryListaClienteId: TIntegerField
      FieldName = 'ClienteId'
      Required = True
    end
    object qryListaData: TDateTimeField
      FieldName = 'Data'
      Required = True
    end
    object qryListaStatus: TStringField
      FieldName = 'Status'
      Required = True
    end
    object qryListaTotal: TFloatField
      FieldName = 'Total'
      Required = True
      DisplayFormat = '#,##0.00'
    end
    object qryListaCep: TStringField
      FieldName = 'Cep'
      Size = 8
    end
    object qryListaLogradouro: TStringField
      FieldName = 'Logradouro'
      Size = 150
    end
    object qryListaBairro: TStringField
      FieldName = 'Bairro'
      Size = 100
    end
    object qryListaCidade: TStringField
      FieldName = 'Cidade'
      Size = 100
    end
    object qryListaUF: TStringField
      FieldName = 'UF'
      FixedChar = True
      Size = 2
    end
    object qryListaClienteNome: TWideStringField
      FieldName = 'ClienteNome'
      ReadOnly = True
      Required = True
      Size = 200
    end
  end
  object dlgSave: TSaveDialog
    Left = 632
    Top = 232
  end
end

object FrmConsultaCliente: TFrmConsultaCliente
  Left = 0
  Top = 0
  Caption = 'Consulta de clientes'
  ClientHeight = 363
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Arial'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 16
  object Label2: TLabel
    Left = 8
    Top = 19
    Width = 180
    Height = 23
    Caption = 'Consulta de Clientes'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
  end
  object PanelTop: TPanel
    Left = 0
    Top = 48
    Width = 624
    Height = 64
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 11
      Top = 19
      Width = 66
      Height = 16
      Caption = 'Descri'#231#227'o:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtNome: TEdit
      Left = 104
      Top = 16
      Width = 389
      Height = 24
      TabOrder = 0
      OnKeyDown = edtNomeKeyDown
    end
    object btnBuscar: TBitBtn
      AlignWithMargins = True
      Left = 504
      Top = 13
      Width = 112
      Height = 30
      Margins.Left = 8
      Margins.Top = 2
      Margins.Right = 4
      Margins.Bottom = 0
      Caption = 'Buscar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FF969696969696FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FF919191D1D1D1969696FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8E8E8EC1C2
        C2959595A0A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FF8E8E8EAEAFAF9D9D9D9E9F9FFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8E8E8EA0A0A0A3A3A39899
        99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF94908F94908F94
        908F8E8E8E939494A5A5A5929393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF9C9C9C9C9C9CC9C8C9DAD9D9C7C5C6A9A6A89897988A8A8AFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFA8A39DD1CECBFEFDFAFEFDFBFFFDFBFF
        FDFCFCFBFAC2BEBFB7B3B3FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        A8A39DFEF6EDFEF9F3FEF9F3FEF9F4FEFAF4FEFAF5FBF7F2B7B3B38D8C8DFF00
        FFFF00FFFF00FFFF00FFFF00FF7F7A77DED1C3FDF3E7FDF5EBFDF5ECFDF6ECFD
        F6EDFEF6EDFEF6EEDDD6D28D8C8DFF00FFFF00FFFF00FFFF00FFFF00FF7F7A77
        E8D6C1FDEFDFFDF1E4FDF2E4FDF2E5FDF2E5FDF2E6FDF2E5E6DCD38D8C8DFF00
        FFFF00FFFF00FFFF00FFFF00FF7F7A77D9C4ACFBE9D4FCEBD8FCEBD8FCEBD9FC
        ECDAFCEDDCFCEFDFE0D5CC8D8C8DFF00FFFF00FFFF00FFFF00FFFF00FF7F7A77
        A39483FBE7D0FCEEDDFCEEDDFCEEDDFCEEDDFCEEDDFAECDC979494FF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7A77C4B29EFCEEDDFCEEDDFCEEDDFC
        EEDDFAECDCD3C8BD979494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF86827FACA094D6C9B9E2D5C4D5C8B9979494979494FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF94908F94908F94908F94
        908FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      TabOrder = 1
      OnClick = btnBuscarClick
    end
  end
  object dbgClientes: TDBGrid
    Left = 0
    Top = 112
    Width = 624
    Height = 251
    Align = alBottom
    DataSource = dsCli
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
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
        Width = 65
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
        Width = 520
        Visible = True
      end>
  end
  object dsCli: TDataSource
    DataSet = qryCli
    Left = 520
    Top = 120
  end
  object qryCli: TUniQuery
    Connection = DmConexao.UniConnection
    SQL.Strings = (
      'SELECT * FROM Clientes')
    Left = 520
    Top = 176
    object qryCliId: TIntegerField
      FieldName = 'Id'
      ReadOnly = True
      Required = True
    end
    object qryCliNome: TWideStringField
      FieldName = 'Nome'
      Required = True
      Size = 200
    end
  end
end

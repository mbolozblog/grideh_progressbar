object futama: Tfutama
  Left = 194
  Top = 147
  Width = 518
  Height = 282
  Caption = 'Persen Progress GridEh'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 502
    Height = 225
    Align = alClient
    AutoFitColWidths = True
    DataSource = ds1
    DynProps = <>
    Flat = True
    FooterRowCount = 1
    IndicatorOptions = [gioShowRowIndicatorEh]
    SumList.Active = True
    TabOrder = 0
    TitleParams.MultiTitle = True
    Columns = <
      item
        DynProps = <>
        EditButtons = <>
        FieldName = 'ID'
        Footers = <>
      end
      item
        DynProps = <>
        EditButtons = <>
        FieldName = 'nama'
        Footer.Alignment = taCenter
        Footer.Value = 'Total :'
        Footer.ValueType = fvtStaticText
        Footers = <>
        Title.Caption = 'Nama Kelurahan'
      end
      item
        DynProps = <>
        EditButtons = <>
        FieldName = 'luas'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = 'Luas (km2)'
      end
      item
        Alignment = taCenter
        DynProps = <>
        EditButtons = <>
        Footers = <>
        Title.Caption = 'Persentase'
        Width = 100
        OnAdvDrawDataCell = dbgrdh1Columns3AdvDrawDataCell
      end>
    object RowDetailData: TRowDetailPanelControlEh
    end
  end
  object stat1: TStatusBar
    Left = 0
    Top = 225
    Width = 502
    Height = 19
    Panels = <
      item
        Alignment = taCenter
        Text = 'mboloz.wordpress.com'
        Width = 50
      end>
  end
  object con1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=test.mdb;Persist Se' +
      'curity Info=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 9
    Top = 174
  end
  object tbl1: TADOTable
    Active = True
    Connection = con1
    CursorType = ctStatic
    LockType = ltReadOnly
    TableName = 'wilayah'
    Left = 39
    Top = 171
    object tbl1ID: TIntegerField
      FieldName = 'ID'
    end
    object tbl1nama: TWideStringField
      FieldName = 'nama'
      Size = 30
    end
    object tbl1luas: TSmallintField
      DisplayLabel = 'luas (km2)'
      DisplayWidth = 18
      FieldName = 'luas'
      DisplayFormat = '#,#0;(#,#0);#,#0'
    end
  end
  object ds1: TDataSource
    DataSet = tbl1
    Left = 73
    Top = 171
  end
end

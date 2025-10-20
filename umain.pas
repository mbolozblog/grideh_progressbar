unit umain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBGridEhGrouping, ToolCtrlsEh, DBGridEhToolCtrls, ComCtrls, DB,
  ADODB, GridsEh, DBAxisGridsEh, DBGridEh;

type
  Tfutama = class(TForm)
    DBGridEh1: TDBGridEh;
    con1: TADOConnection;
    tbl1: TADOTable;
    ds1: TDataSource;
    tbl1ID: TIntegerField;
    tbl1nama: TWideStringField;
    tbl1luas: TSmallintField;
    stat1: TStatusBar;
    procedure dbgrdh1Columns3AdvDrawDataCell(Sender: TCustomDBGridEh; Cell,
      AreaCell: TGridCoord; Column: TColumnEh; const ARect: TRect;
      var Params: TColCellParamsEh; var Processed: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  futama: Tfutama;

implementation

{$R *.dfm}


procedure Tfutama.dbgrdh1Columns3AdvDrawDataCell(Sender: TCustomDBGridEh;
  Cell, AreaCell: TGridCoord; Column: TColumnEh; const ARect: TRect;
  var Params: TColCellParamsEh; var Processed: Boolean);
begin
if (tbl1.RecordCount=0) or (tbl1.Active=False)then Abort;

  Sender.DefaultDrawColumnDataCell(Cell, AreaCell, Column, ARect, Params);
  DrawProgressBarEh(tbl1.FieldByName('luas').AsFloat, 0, DBGridEh1.Columns[2].Footer.SumValue,
  Sender.Canvas, ARect, clSkyBlue, cl3DDkShadow, clNone);
  Processed := True;
end;

end.

unit uExcelExport;

interface

uses
  Data.DB;

type
  TExcelExport = class
  public
    class procedure ExportToCSV(ADataSet: TDataSet; const AFileName: string);
  end;

implementation

uses
  System.SysUtils, System.Classes, System.StrUtils;

class procedure TExcelExport.ExportToCSV(ADataSet: TDataSet; const AFileName: string);
var
  SL: TStringList;
  I: Integer;
  Row: string;
  V: string;
  FS: TFileStream;
  BOM: TBytes;
begin
  if ADataSet = nil then
    Exit;
  SL := TStringList.Create;
  try
    Row := '';
    for I := 0 to ADataSet.FieldCount - 1 do
    begin
      if I > 0 then
        Row := Row + ';';
      Row := Row + '"' + StringReplace(ADataSet.Fields[I].FieldName, '"', '""', [rfReplaceAll]) + '"';
    end;
    SL.Add(Row);
    ADataSet.DisableControls;
    try
      ADataSet.First;
      while not ADataSet.Eof do
      begin
        Row := '';
        for I := 0 to ADataSet.FieldCount - 1 do
        begin
          if I > 0 then
            Row := Row + ';';
          V := ADataSet.Fields[I].AsString;
          V := StringReplace(V, '"', '""', [rfReplaceAll]);
          Row := Row + '"' + V + '"';
        end;
        SL.Add(Row);
        ADataSet.Next;
      end;
    finally
      ADataSet.EnableControls;
    end;
    FS := TFileStream.Create(AFileName, fmCreate);
    try
      BOM := TEncoding.UTF8.GetPreamble;
      if Length(BOM) > 0 then
        FS.WriteBuffer(BOM[0], Length(BOM));
      SL.SaveToStream(FS, TEncoding.UTF8);
    finally
      FS.Free;
    end;
  finally
    SL.Free;
  end;
end;

end.

unit uLogger;

interface

uses
  System.SysUtils;

type
  TLogger = class
  public
    class procedure Log(const Msg: string);
  end;

implementation

uses
  System.IOUtils;

class procedure TLogger.Log(const Msg: string);
var
  LPath: string;
  LLine: string;
begin
  LPath := TPath.Combine(ExtractFilePath(ParamStr(0)), 'log.txt');
  LLine := Format('[%s] %s', [FormatDateTime('yyyy-mm-dd hh:nn:ss', Now), Msg]);
  TFile.AppendAllText(LPath, LLine + sLineBreak, TEncoding.UTF8);
end;

end.

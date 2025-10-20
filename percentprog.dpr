program percentprog;

uses
  Forms,
  umain in 'umain.pas' {futama};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(Tfutama, futama);
  Application.Run;
end.

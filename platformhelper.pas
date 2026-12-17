unit PlatformHelper;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, LCLType, Controls, Menus
  {$IFDEF LCLCocoa}, CocoaInt{$ENDIF};

procedure AdaptFeatures;
procedure AdaptMenus;

implementation

uses
  UnitMain;

procedure AdaptFeatures;
begin
  {$IFDEF LCLCocoa}
  CocoaInt.CocoaIconUse:=true;
  {$ENDIF}
end;

procedure AdaptMenus;
begin
  { File Menu }
  FormMain.FileReset.ShortCut:=ShortCut(VK_N, [ssModifier]);
  {$IFDEF Darwin}
  FormMain.FileExit.Enabled:=False;
  FormMain.FileExit.Visible:=False;
  FormMain.Separator3.Visible:=False;
  FormMain.FileParse.ShortCut:=ShortCut(VK_ENTER, [ssModifier]);
  FormMain.FileConstruct.ShortCut:=ShortCut(VK_ENTER, [ssModifier, ssShift]);
  {$ELSE}
  FormMain.FileParse.ShortCut:=ShortCut(VK_F5, []);
  FormMain.FileConstruct.ShortCut:=ShortCut(VK_F5, [ssShift]);
  {$ENDIF}

  { Edit Menu}
  FormMain.EditUndo.ShortCut:=ShortCut(VK_Z, [ssModifier]);
  FormMain.EditCut.ShortCut:=ShortCut(VK_X, [ssModifier]);
  FormMain.EditCopy.ShortCut:=ShortCut(VK_C, [ssModifier]);
  FormMain.EditCut.ShortCut:=ShortCut(VK_X, [ssModifier]);
  FormMain.EditPaste.ShortCut:=ShortCut(VK_V, [ssModifier]);
  FormMain.EditSelectAll.ShortCut:=ShortCut(VK_A, [ssModifier]);

  { Help Menu }
  {$IFDEF Darwin}
  FormMain.MenuItemHelpAbout.Enabled:=False;
  FormMain.MenuItemHelpAbout.Visible:=False;
  {$ENDIF}
end;

end.


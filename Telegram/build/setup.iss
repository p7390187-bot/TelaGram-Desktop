#define MyAppShortName "TelaGram"
#define MyAppName "TelaGram"
#define MyAppGroupName "TelaGram"
#define MyAppPublisher "TelaGram"
#define MyAppURL "https://github.com/p7390187-bot/TelaGram-Desktop"
#define MyAppExeName "TelaGram.exe"
; Fork: own AppId, so it never upgrades/uninstalls (and wipes tdata of) an official 64Gram install.
#define MyAppId "ED78B07D-B951-440F-8EBE-2786EAE23692"
#define CurrentYear GetDateTimeString('yyyy','','')

[Setup]
; NOTE: The value of AppId uniquely identifies this application.
; Do not use the same AppId value in installers for other applications.
; (To generate a new GUID, click Tools | Generate GUID inside the IDE.)
AppId={{{#MyAppId}}
AppName={#MyAppShortName}
AppVersion={#MyAppVersion}
AppCopyright={#MyAppPublisher} 2014-{#CurrentYear}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={userappdata}\{#MyAppName}
DefaultGroupName={#MyAppGroupName}
AllowNoIcons=yes
OutputDir={#ReleasePath}
SetupIconFile={#SourcePath}..\Resources\art\icon256.ico
UninstallDisplayName={#MyAppShortName}
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/ultra64
SolidCompression=yes
; Fork: smallest setup. 256 MB dictionary ~ the whole exe; setup needs that much RAM to unpack.
LZMAUseSeparateProcess=yes
LZMADictionarySize=262144
LZMANumFastBytes=273
DisableStartupPrompt=yes
PrivilegesRequired=lowest
VersionInfoVersion={#MyAppVersion}.0
CloseApplications=force
DisableDirPage=no
DisableProgramGroupPage=no
; Rebrand: old installs used the "64Gram Ghost" group; move shortcuts to the new one.
UsePreviousGroup=no
; Rebrand: old installs live in %APPDATA%\64Gram*; always offer %APPDATA%\TelaGram,
; [Code] moves tdata (login) from the previous folder.
UsePreviousAppDir=no
WizardStyle=modern

#ifndef MyOutputBaseFilename
  #if MyBuildTarget == "winarm"
    #define MyOutputBaseFilename "TelaGram-setup-arm64." + MyAppVersionFull
  #elif MyBuildTarget == "win64"
    #define MyOutputBaseFilename "TelaGram-setup-x64." + MyAppVersionFull
  #else
    #define MyOutputBaseFilename "TelaGram-setup." + MyAppVersionFull
  #endif
#endif
OutputBaseFilename={#MyOutputBaseFilename}

#if MyBuildTarget == "winarm"
  ArchitecturesAllowed="arm64"
  #define ArchModulesFolder "arm64"
  AppVerName={#MyAppName} {#MyAppVersion} arm64
#elif MyBuildTarget == "win64"
  ArchitecturesAllowed="x64compatible"
  ArchitecturesInstallIn64BitMode="x64compatible"
  #define ArchModulesFolder "x64"
  AppVerName={#MyAppShortName} {#MyAppVersion} 64bit
#else
  #define ArchModulesFolder "x86"
  AppVerName={#MyAppName} {#MyAppVersion} 32bit
#endif

#define ModulesFolder "modules\" + ArchModulesFolder

[Languages]
Name: "ru";      MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "it";      MessagesFile: "compiler:Languages\Italian.isl"
Name: "es";      MessagesFile: "compiler:Languages\Spanish.isl"
Name: "de";      MessagesFile: "compiler:Languages\German.isl"
Name: "nl";      MessagesFile: "compiler:Languages\Dutch.isl"
Name: "pt_BR";   MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "fr";      MessagesFile: "compiler:Languages\French.isl"
Name: "ua";      MessagesFile: "compiler:Languages\Ukrainian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#ReleasePath}\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#ReleasePath}\Updater.exe"; DestDir: "{app}"; Flags: ignoreversion
#if MyBuildTarget != "winarm"
Source: "{#ReleasePath}\{#ModulesFolder}\d3d\d3dcompiler_47.dll"; DestDir: "{app}\{#ModulesFolder}\d3d"; Flags: ignoreversion skipifsourcedoesntexist
#endif
; NOTE: Don't use "Flags: ignoreversion" on any shared system files

[Icons]
Name: "{group}\{#MyAppShortName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{cm:UninstallProgram,{#MyAppShortName}}"; Filename: "{uninstallexe}"
Name: "{userdesktop}\{#MyAppShortName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppShortName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[InstallDelete]
; Rebrand from "64Gram Ghost": same AppId and folder (tdata kept), drop the old exe and shortcuts.
Type: files; Name: "{app}\64Gram.exe"
Type: filesandordirs; Name: "{userprograms}\64Gram Ghost"
Type: files; Name: "{userdesktop}\64Gram Ghost.lnk"

[UninstallDelete]
Type: files; Name: "{app}\data"
Type: files; Name: "{app}\data_config"
Type: files; Name: "{app}\log.txt"
Type: filesandordirs; Name: "{app}\DebugLogs"
Type: filesandordirs; Name: "{app}\tupdates"
Type: filesandordirs; Name: "{app}\tdata"
Type: filesandordirs; Name: "{app}\tcache"
Type: filesandordirs; Name: "{app}\tdumps"
Type: filesandordirs; Name: "{app}\modules"
Type: dirifempty; Name: "{app}"
Type: files; Name: "{userappdata}\{#MyAppName}\data"
Type: files; Name: "{userappdata}\{#MyAppName}\data_config"
Type: files; Name: "{userappdata}\{#MyAppName}\log.txt"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\DebugLogs"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\tupdates"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\tdata"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\tcache"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\tdumps"
Type: filesandordirs; Name: "{userappdata}\{#MyAppName}\modules"
Type: dirifempty; Name: "{userappdata}\{#MyAppName}"

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var ResultCode: Integer;
begin
  if CurUninstallStep = usUninstall then
  begin
    Exec(ExpandConstant('{app}\{#MyAppExeName}'), '-cleanup', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  end;
end;

const CSIDL_DESKTOPDIRECTORY = $0010;
      CSIDL_COMMON_DESKTOPDIRECTORY = $0019;

function SameDir(const A, B: String): Boolean;
begin
  Result := CompareText(RemoveBackslashUnlessRoot(A), RemoveBackslashUnlessRoot(B)) = 0;
end;

// WizardForm.PrevAppDir is empty with UsePreviousAppDir=no: read the
// uninstall key, it still holds the old folder until the install ends.
function PreviousAppDir: String;
var Key: String;
begin
  Key := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{' + '{#MyAppId}' + '}_is1';
  if not RegQueryStringValue(HKEY_CURRENT_USER, Key, 'Inno Setup: App Path', Result) then
    if not RegQueryStringValue(HKEY_LOCAL_MACHINE, Key, 'Inno Setup: App Path', Result) then
      Result := '';
end;

// Rebrand: the previous install of this AppId may be in another folder
// (%APPDATA%\64Gram...). Move its tdata (accounts, settings) to the new
// folder and drop the old program files, so login is kept.
procedure MigrateFromPreviousDir;
var OldDir, NewDir: String;
    ResultCode: Integer;
begin
  OldDir := PreviousAppDir;
  NewDir := ExpandConstant('{app}');
  Log('Install folder: ' + NewDir + ', previous: ' + OldDir);
  if (OldDir = '') or SameDir(OldDir, NewDir) or not DirExists(OldDir) then
    Exit;
  // The old exe is not in {app}, so CloseApplications does not cover it.
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM {#MyAppExeName}', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  Sleep(1000);
  if DirExists(AddBackslash(OldDir) + 'tdata') then
  begin
    if DirExists(AddBackslash(NewDir) + 'tdata') then
    begin
      Log('Both folders have tdata, keeping the old folder untouched.');
      Exit;
    end;
    ForceDirectories(NewDir);
    if not RenameFile(AddBackslash(OldDir) + 'tdata', AddBackslash(NewDir) + 'tdata') then
    begin
      // shortcut: no copy fallback (other drive / locked files), the old folder stays.
      Log('Could not move tdata, keeping the old folder untouched.');
      Exit;
    end;
    Log('tdata moved to ' + NewDir);
  end;
  DeleteFile(AddBackslash(OldDir) + '{#MyAppExeName}');
  DeleteFile(AddBackslash(OldDir) + '64Gram.exe');
  DeleteFile(AddBackslash(OldDir) + 'Updater.exe');
  DeleteFile(AddBackslash(OldDir) + 'unins000.exe');
  DeleteFile(AddBackslash(OldDir) + 'unins000.dat');
  DeleteFile(AddBackslash(OldDir) + 'log.txt');
  DelTree(AddBackslash(OldDir) + 'modules', True, True, True);
  DelTree(AddBackslash(OldDir) + 'DebugLogs', True, True, True);
  DelTree(AddBackslash(OldDir) + 'tupdates', True, True, True);
  RemoveDir(OldDir);
end;

procedure CurStepChanged(CurStep: TSetupStep);
var ResultCode: Integer;
    HasOldKey: Boolean;
    HasNewKey: Boolean;
    HasOldLnk: Boolean;
    HasNewLnk: Boolean;
    UserDesktopLnk: String;
    CommonDesktopLnk: String;
begin
  if CurStep = ssInstall then
    MigrateFromPreviousDir;
  if CurStep = ssPostInstall then
  begin
    Exec(ExpandConstant('{app}\Updater.exe'), '-migrate', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
    HasNewKey := RegKeyExists(HKEY_CURRENT_USER, 'Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\{{#MyAppId}}_is1') or RegKeyExists(HKEY_CURRENT_USER, 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{{#MyAppId}}_is1');
    HasOldKey := RegKeyExists(HKEY_LOCAL_MACHINE, 'SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\{{#MyAppId}}_is1') or RegKeyExists(HKEY_LOCAL_MACHINE, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{{#MyAppId}}_is1');
    UserDesktopLnk := ExpandFileName(GetShellFolderByCSIDL(CSIDL_DESKTOPDIRECTORY, False) + '\{#MyAppShortName}.lnk');
    CommonDesktopLnk := ExpandFileName(GetShellFolderByCSIDL(CSIDL_COMMON_DESKTOPDIRECTORY, False) + '\{#MyAppShortName}.lnk');
    HasNewLnk := FileExists(UserDesktopLnk);
    HasOldLnk := FileExists(CommonDesktopLnk) and (UserDesktopLnk <> CommonDesktopLnk);
    if (HasOldKey and HasNewKey) or (HasOldLnk and HasNewLnk) then
    begin
      if (GetWindowsVersion >= $06000000) then // Vista or later
        ShellExec('runas', ExpandConstant('{app}\{#MyAppExeName}'), '-fixprevious', '', SW_SHOW, ewWaitUntilTerminated, ResultCode)
      else
        ShellExec('', ExpandConstant('{app}\{#MyAppExeName}'), '-fixprevious', '', SW_SHOW, ewWaitUntilTerminated, ResultCode);
    end;
  end;
end;

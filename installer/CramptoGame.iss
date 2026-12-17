; Installer of CramptoGame, built with Inno Setup
; 1. Export the game from Godot (Windows Desktop preset): it writes build/windows/CramptoGame.exe
; 2. Open this file in Inno Setup, then Build > Compile (Ctrl+F9)
;    or run: "C:\Program Files\Inno Setup 7\ISCC.exe" installer\CramptoGame.iss
; The installer is written in build/installer/
; For a new version: change AppVersion here and the version of the Godot export preset

#define AppName "CramptoGame"
#define AppVersion "1.0.0"
#define AppPublisher "Groupe CramptoGame - BUT Informatique"
#define AppExe "CramptoGame.exe"

[Setup]
; Unique id of the game: never change it, Windows uses it to know that a new version replaces the old one
AppId={{5F66CB8D-78D8-4820-9751-10333BF463CA}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
; The player chooses to install for everyone (needs admin) or only for themselves (no admin)
PrivilegesRequiredOverridesAllowed=dialog
; The game exported by Godot is a 64 bits program
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\build\installer
OutputBaseFilename=CramptoGame_Setup_{#AppVersion}
SetupIconFile=..\game\assets\icon.ico
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; The PCK is embedded in the exe (option of the export preset), so the game is a single file
Source: "..\build\windows\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{group}\Désinstaller {#AppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent

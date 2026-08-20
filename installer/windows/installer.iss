; Inno Setup script for the Nextcloud Password Client Windows installer.
; Compiled by the GitHub Actions release workflow with:
;   ISCC.exe /DMyAppVersion=<version> /DBuildDir=<flutter release dir> installer.iss

#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#ifndef BuildDir
  #define BuildDir "..\..\build\windows\x64\runner\Release"
#endif

#define MyAppName "Nextcloud Password Client"
#define MyAppExeName "nextcloud_password_client.exe"

[Setup]
AppId={{B7A0E86F-6F86-4B34-9F5B-2C9B8B2D9F41}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=jonatanjacobsson
AppPublisherURL=https://github.com/jonatanjacobsson/nextcloud_password_client
AppSupportURL=https://github.com/jonatanjacobsson/nextcloud_password_client/issues
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=Output
OutputBaseFilename=nextcloud_password_client-{#MyAppVersion}-windows-setup
SetupIconFile=..\..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; per-user install by default, no admin required; the dialog still allows
; an all-users install when elevated
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#BuildDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent

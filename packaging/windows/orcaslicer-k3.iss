#define AppName "OrcaSlicer-K3"
#define AppVersion "2.6.0-dev"
#define AppPublisher "OrcaSlicer-K3 Fork"
#define SourceDir "C:\Users\Corey\Documents\OrcaSlicer-K3-Fork\OrcaSlicer\build-k3\installer-stage"
#define OutputDir "C:\Users\Corey\Documents\OrcaSlicer-K3-Fork\OrcaSlicer\build-k3"

[Setup]
AppId={{6B1F4C2A-9D3E-4F7A-B8C5-1E2D3F4A5B6C}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\OrcaSlicer-K3
DefaultGroupName=OrcaSlicer-K3
OutputDir={#OutputDir}
OutputBaseFilename=OrcaSlicer-K3_Windows_Installer_V2.6.0-dev_x64
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
VersionInfoVersion=2.6.0.0
VersionInfoCompany={#AppPublisher}
VersionInfoDescription={#AppName}
UninstallDisplayName={#AppName}

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
Name: "{autoprograms}\OrcaSlicer-K3\OrcaSlicer-K3"; Filename: "{app}\orca-slicer.exe"
Name: "{autodesktop}\OrcaSlicer-K3"; Filename: "{app}\orca-slicer.exe"

[Run]
Filename: "{app}\orca-slicer.exe"; Description: "Launch OrcaSlicer-K3"; Flags: nowait postinstall skipifsilent

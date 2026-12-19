; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{6F2C9A41-B7D3-48E5-A01F-C93E5D2B7A68}
AppName=TheDarkOne
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\TheDarkOne
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheDarkOne-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\TheDarkOne.vst3\*"; DestDir: "{commoncf64}\VST3\TheDarkOne.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\TheDarkOne.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\TheDarkOne"; Filename: "{app}\TheDarkOne.exe"; Components: standalone

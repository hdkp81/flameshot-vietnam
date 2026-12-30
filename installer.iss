[Setup]
AppId=FlameshotVN-hdkp81
AppName=Flameshot VN
AppVersion=15.0.0
AppPublisher=hdkp81
AppPublisherURL=https://github.com/hdkp81/flameshot-vietnam
DefaultDirName={autopf}\FlameshotVN
DefaultGroupName=Flameshot VN
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile=LICENSE
SetupIconFile=data\img\app\flameshot.ico
UninstallDisplayIcon={app}\bin\flameshot.exe
OutputDir=dist
OutputBaseFilename=FlameshotVN-15.0.0-Setup
Compression=lzma2
SolidCompression=yes

[Files]
Source: "C:\FlameshotVN2\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion; Excludes: "flameshot.ini,thu-icon.exe,Qt6*d.dll,*.pdb"
Source: "LICENSE"; DestDir: "{app}"

[Tasks]
Name: "desktopicon"; Description: "Tạo biểu tượng ngoài màn hình"
Name: "startup"; Description: "Khởi động cùng Windows"

[Icons]
Name: "{group}\Flameshot VN"; Filename: "{app}\bin\flameshot.exe"
Name: "{autodesktop}\Flameshot VN"; Filename: "{app}\bin\flameshot.exe"; Tasks: desktopicon
Name: "{commonstartup}\Flameshot VN"; Filename: "{app}\bin\flameshot.exe"; Tasks: startup

[Run]
Filename: "{app}\bin\flameshot.exe"; Description: "Chạy Flameshot VN"; Flags: nowait postinstall skipifsilent

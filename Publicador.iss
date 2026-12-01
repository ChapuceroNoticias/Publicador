; Instalador .exe del Publicador · El Chapucero (Inno Setup 6, gratis: https://jrsoftware.org/isdl.php)
; Para crear el .exe: abre este archivo con Inno Setup y presiona "Compile" (Ctrl+F9).

#define Version "1.11.1"

[Setup]
AppId={{3F6B1A52-9C1E-4D7A-8B2F-6E4C0A1D5B77}
AppName=Publicador · El Chapucero
AppVersion={#Version}
AppPublisher=El Chapucero
DefaultDirName={localappdata}\PublicadorChapucero\instalador
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputBaseFilename=Instalar_Publicador_Chapucero_{#Version}
SetupIconFile=app\icono.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
Uninstallable=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Files]
Source: "app\*"; DestDir: "{app}\app"; Flags: recursesubdirs ignoreversion
Source: "instalar.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "desinstalar.ps1"; DestDir: "{app}"; Flags: ignoreversion

[Run]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\instalar.ps1"" -Origen ""{app}"""; \
  StatusMsg: "Instalando (se abrirá una ventana con el avance)..."; Flags: waituntilterminated

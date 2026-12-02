; Installatore Windows di FerroGest - (c) Enrico Migliorati IU1MVI
Unicode true
!define APP "FerroGest"
!ifndef VERSION
!define VERSION "1.0.0"
!endif
Name "${APP} ${VERSION}"
OutFile "FerroGest-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\FerroGest"
RequestExecutionLevel user
Icon "FerroGest.ico"
UninstallIcon "FerroGest.ico"
SetCompressor /SOLID lzma
Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
Section "Install"
  nsExec::Exec 'taskkill /F /IM FerroGest.exe'
  Sleep 800
  SetOutPath "$INSTDIR"
  File "FerroGest.exe"
  File "FerroGest.ico"
  File "LEGGIMI.txt"
  WriteUninstaller "$INSTDIR\Disinstalla.exe"
  CreateShortCut "$SMPROGRAMS\FerroGest.lnk" "$INSTDIR\FerroGest.exe" "" "$INSTDIR\FerroGest.ico"
  CreateShortCut "$DESKTOP\FerroGest.lnk" "$INSTDIR\FerroGest.exe" "" "$INSTDIR\FerroGest.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest" "DisplayName" "FerroGest"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest" "Publisher" "Enrico Migliorati IU1MVI"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest" "DisplayIcon" "$INSTDIR\FerroGest.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest" "UninstallString" '"$INSTDIR\Disinstalla.exe"'
  Exec '"$INSTDIR\FerroGest.exe"'
SectionEnd
Section "Uninstall"
  nsExec::Exec 'taskkill /F /IM FerroGest.exe'
  Sleep 800
  Delete "$INSTDIR\FerroGest.exe"
  Delete "$INSTDIR\FerroGest.exe.old"
  Delete "$INSTDIR\FerroGest.ico"
  Delete "$INSTDIR\LEGGIMI.txt"
  Delete "$INSTDIR\Disinstalla.exe"
  RMDir "$INSTDIR"
  Delete "$SMPROGRAMS\FerroGest.lnk"
  Delete "$DESKTOP\FerroGest.lnk"
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "FerroGest"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\FerroGest"
SectionEnd

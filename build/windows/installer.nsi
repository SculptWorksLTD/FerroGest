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
  ; porte per telefoni, tablet e altri computer: aperte SOLO sulle reti private (e di dominio), mai sulle pubbliche.
  ; Windows chiede il permesso (una volta); se si risponde No, FerroGest lo richiede dalla pagina Controllo.
  nsExec::ExecToStack 'powershell -NoProfile -NonInteractive -Command "if (Get-NetFirewallRule -DisplayName ''FerroGest telefoni e tablet'' -ErrorAction SilentlyContinue) { ''ok'' }"'
  Pop $0
  Pop $1
  StrCmp $1 "ok$\r$\n" fwdone
  ExecShellWait "runas" "powershell.exe" "-NoProfile -WindowStyle Hidden -Command $\"Get-NetFirewallRule -DisplayName 'FerroGest*' -ErrorAction SilentlyContinue | Remove-NetFirewallRule; New-NetFirewallRule -DisplayName 'FerroGest telefoni e tablet' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 8441 -Profile Private,Domain; New-NetFirewallRule -DisplayName 'FerroGest altri computer' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 8442 -Profile Private,Domain; New-NetFirewallRule -DisplayName 'FerroGest ricerca in rete' -Direction Inbound -Action Allow -Protocol UDP -LocalPort 8443 -Profile Private,Domain$\"" SW_HIDE
  fwdone:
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
  ExecShellWait "runas" "powershell.exe" "-NoProfile -WindowStyle Hidden -Command $\"Get-NetFirewallRule -DisplayName 'FerroGest*' -ErrorAction SilentlyContinue | Remove-NetFirewallRule$\"" SW_HIDE
SectionEnd

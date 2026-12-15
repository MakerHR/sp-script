@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
title IMPRESSORA - Restaurar Microsoft Print to PDF
set "AQUI=%~dp0"
set "SP_LANCADOR=%~f0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$id=[Security.Principal.WindowsIdentity]::GetCurrent(); $p=New-Object Security.Principal.WindowsPrincipal($id); if ($p.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { exit 0 }; Start-Process -FilePath $env:SP_LANCADOR -Verb RunAs -Wait -ErrorAction Stop; exit 42"
if errorlevel 42 exit /b
if errorlevel 1 goto :sem_permissao
cls
echo ============================================================
echo   IMPRESSORA - Restaurar Microsoft Print to PDF
echo ============================================================
echo.
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%AQUI%05_Restaurar_Impressao_em_PDF.ps1"
goto :fim
:sem_permissao
echo.
echo  Permissão de administrador não concedida. Nada foi alterado.
:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title GAMES - Modo de Jogo e gravação em segundo plano
fltmc >nul 2>&1
if %errorlevel% neq 0 goto :pedir_admin
goto :inicio

:pedir_admin
echo.
echo  Este script precisa de permissão de Administrador.
echo  Confirme a janela do Windows que vai aparecer...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -Wait -ErrorAction Stop"
if errorlevel 1 goto :sem_permissao
exit /b

:sem_permissao
echo.
echo  Permissão de administrador não concedida. Nada foi alterado.
pause
exit /b

:inicio
cd /d "%~dp0"
cls
echo ============================================================
echo   GAMES - Modo de Jogo e gravação em segundo plano
echo ============================================================
echo.
echo  [1] Aplicar: ligar o Modo de Jogo e DESLIGAR a gravação em segundo
echo      plano do Xbox Game Bar (Game DVR), que pode reduzir o FPS.
echo  [2] Reverter: religar a gravação em segundo plano.
echo  [0] Cancelar
echo.
choice /c 120 /n /m "Opção: "
if errorlevel 3 goto :fim
if errorlevel 2 goto :reverter
echo.
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 1 /f >nul
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul
echo  Modo de Jogo ligado e gravação em segundo plano desligada.
echo  Reinicie o computador para garantir que tudo seja aplicado.
goto :fim
:reverter
echo.
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 1 /f >nul
echo  Gravação em segundo plano religada.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

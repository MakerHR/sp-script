@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Mostrar senhas de Wi-Fi salvas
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
echo   REDE - Mostrar senhas de Wi-Fi salvas
echo ============================================================
echo.
setlocal EnableDelayedExpansion
echo  Redes Wi-Fi salvas neste computador e suas senhas.
echo  (Se nada aparecer abaixo do nome da rede, ela é aberta ou sem senha salva.)
echo.
for /f "tokens=1,* delims=:" %%A in ('netsh wlan show profiles ^| findstr /C:" : "') do (
    set "perfil=%%B"
    set "perfil=!perfil:~1!"
    echo ------------------------------------------------------------
    echo  Rede : !perfil!
    netsh wlan show profile name="!perfil!" key=clear | findstr /I /C:"Key Content" /C:"da Chave" /C:"de la clave"
)
echo ------------------------------------------------------------

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

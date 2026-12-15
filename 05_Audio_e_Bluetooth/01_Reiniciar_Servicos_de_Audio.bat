@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title AUDIO - Reiniciar serviços de áudio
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
echo   AUDIO - Reiniciar serviços de áudio
echo ============================================================
echo.
echo  Resolve: sem som, dispositivo de áudio que não aparece, som que some
echo  depois de suspender o computador.
echo.
echo [1/3] Parando os serviços de áudio...
net stop audiosrv /y
net stop AudioEndpointBuilder /y
echo.
echo [2/3] Garantindo inicialização automática...
sc config AudioEndpointBuilder start= auto >nul
sc config audiosrv start= auto >nul
echo.
echo [3/3] Iniciando os serviços...
net start AudioEndpointBuilder
net start audiosrv
echo.
echo  Concluído. Vou abrir as configurações de som: confira se o dispositivo
echo  de saída correto está selecionado.
start "" ms-settings:sound

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

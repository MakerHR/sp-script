@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title BLUETOOTH - Reiniciar serviços de Bluetooth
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
echo   BLUETOOTH - Reiniciar serviços de Bluetooth
echo ============================================================
echo.
echo  Resolve: Bluetooth que não liga, não encontra aparelhos ou
echo  desconecta sozinho (fones, mouse, teclado, controle).
echo.
echo [1/3] Restaurando a inicialização padrão do serviço...
sc config bthserv start= demand >nul
echo [2/3] Reiniciando o serviço de Bluetooth...
net stop bthserv /y
net start bthserv
echo [3/3] Reiniciando o serviço de Bluetooth do usuário...
powershell -NoProfile -Command "Get-Service -Name 'BluetoothUserService*' -ErrorAction SilentlyContinue | Restart-Service -Force -ErrorAction SilentlyContinue"
echo.
echo  Concluído. Vou abrir as configurações de Bluetooth. Se o aparelho ainda
echo  não conectar, remova-o da lista e pareie de novo.
start "" ms-settings:bluetooth

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

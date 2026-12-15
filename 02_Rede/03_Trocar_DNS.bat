@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Trocar servidor DNS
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
echo   REDE - Trocar servidor DNS
echo ============================================================
echo.
echo  Escolha o servidor DNS para os adaptadores de rede ativos:
echo.
echo    [1] Google                 8.8.8.8 / 8.8.4.4
echo    [2] Cloudflare             1.1.1.1 / 1.0.0.1
echo    [3] Quad9                  9.9.9.9 / 149.112.112.112
echo    [4] Automático (volta ao padrão do provedor/roteador)
echo    [0] Cancelar
echo.
choice /c 12340 /n /m "Opção: "
if errorlevel 5 goto :fim
if errorlevel 4 goto :automatico
if errorlevel 3 goto :quad9
if errorlevel 2 goto :cloudflare
set "DNS1=8.8.8.8"
set "DNS2=8.8.4.4"
goto :aplicar
:cloudflare
set "DNS1=1.1.1.1"
set "DNS2=1.0.0.1"
goto :aplicar
:quad9
set "DNS1=9.9.9.9"
set "DNS2=149.112.112.112"
goto :aplicar
:aplicar
echo.
echo  Aplicando DNS %DNS1% e %DNS2% ...
powershell -NoProfile -Command "Get-NetAdapter -Physical | Where-Object Status -eq 'Up' | Set-DnsClientServerAddress -ServerAddresses ('%DNS1%','%DNS2%')"
ipconfig /flushdns >nul
echo.
echo  Concluído. O DNS foi alterado.
goto :fim
:automatico
echo.
echo  Voltando o DNS para automático...
powershell -NoProfile -Command "Get-NetAdapter -Physical | Where-Object Status -eq 'Up' | Set-DnsClientServerAddress -ResetServerAddresses"
ipconfig /flushdns >nul
echo.
echo  Concluído. O DNS voltou ao padrão.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

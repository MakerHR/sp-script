@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Reiniciar adaptadores de rede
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
echo   REDE - Reiniciar adaptadores de rede
echo ============================================================
echo.
echo  Reiniciando os adaptadores de rede físicos (Wi-Fi e Ethernet).
echo  A conexão vai cair por alguns segundos...
echo.
powershell -NoProfile -Command "Get-NetAdapter -Physical | Where-Object Status -ne 'Disabled' | Restart-NetAdapter -Confirm:$false"
echo.
echo  Aguardando a conexão voltar...
timeout /t 8 /nobreak >nul
echo.
powershell -NoProfile -Command "Get-NetAdapter -Physical | Format-Table Name, Status, LinkSpeed -AutoSize"

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

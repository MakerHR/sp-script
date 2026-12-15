@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Limpar DNS e renovar IP (reparo rápido)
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
echo   REDE - Limpar DNS e renovar IP (reparo rápido)
echo ============================================================
echo.
echo  Reparo rápido de conexão (não exige reiniciar o PC).
echo.
echo [1/4] Limpando o cache de DNS...
ipconfig /flushdns
echo.
echo [2/4] Liberando o IP...
ipconfig /release >nul
echo [3/4] Renovando o IP...
ipconfig /renew
echo.
echo [4/4] Registrando o DNS...
ipconfig /registerdns >nul
echo.
echo ---- Teste de conexão ----
echo.
echo Internet por IP (8.8.8.8):
ping -n 2 8.8.8.8
echo.
echo Resolução de nomes (google.com):
ping -n 2 google.com
echo.
echo  Se o primeiro teste funcionou e o segundo não, o problema é o DNS:
echo  use o script 03_Trocar_DNS.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

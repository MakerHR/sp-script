@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Diagnóstico de rede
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
echo   REDE - Diagnóstico de rede
echo ============================================================
echo.
set "REL=%TEMP%\Diagnostico_Rede.txt"
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "REL=%%D\Diagnostico_Rede.txt"
set "GW="
for /f "usebackq delims=" %%G in (`powershell -NoProfile -Command "(Get-NetRoute -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue | Sort-Object RouteMetric | Select-Object -First 1).NextHop"`) do set "GW=%%G"

echo  Coletando informações. Isso pode levar cerca de 1 minuto...
echo.

> "%REL%" echo ===== DIAGNOSTICO DE REDE - %DATE% %TIME% =====
>> "%REL%" echo.
>> "%REL%" echo ----- CONFIGURACAO DE IP -----
ipconfig /all >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- PING NO ROTEADOR: %GW% -----
if defined GW ping -n 4 %GW% >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- PING NA INTERNET: 8.8.8.8 -----
ping -n 4 8.8.8.8 >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- PING POR NOME: google.com -----
ping -n 4 google.com >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- NSLOOKUP: google.com -----
nslookup google.com >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- ROTA ATE 8.8.8.8 -----
tracert -d -h 12 -w 1000 8.8.8.8 >> "%REL%" 2>&1
>> "%REL%" echo.
>> "%REL%" echo ----- WI-FI -----
netsh wlan show interfaces >> "%REL%" 2>&1

echo [1/3] Roteador...
if not defined GW goto :semgw
ping -n 2 %GW% | find "TTL=" >nul
if errorlevel 1 (echo        FALHA - o roteador não responde. Verifique cabo, Wi-Fi ou reinicie o roteador.) else (echo        OK - o roteador %GW% respondeu.)
goto :teste2
:semgw
echo        FALHA - nenhum gateway encontrado. O PC não está conectado a uma rede.

:teste2
echo [2/3] Internet por IP (8.8.8.8)...
ping -n 2 8.8.8.8 | find "TTL=" >nul
if errorlevel 1 (set "NETOK=0") else (set "NETOK=1")
if "%NETOK%"=="1" (echo        OK - a saída para a Internet funciona.) else (echo        FALHA - sem acesso à Internet. O problema pode ser o roteador ou o provedor.)

echo [3/3] DNS (google.com)...
ping -n 2 google.com | find "TTL=" >nul
if errorlevel 1 (set "DNSOK=0") else (set "DNSOK=1")
if "%DNSOK%"=="1" (echo        OK - o DNS funciona.) else (echo        FALHA - o DNS não está resolvendo nomes.)

echo.
if "%NETOK%%DNSOK%"=="10" echo  DIAGNÓSTICO: há internet, mas o DNS falha. Use o script 03_Trocar_DNS.
if "%NETOK%"=="0" echo  DIAGNÓSTICO: sem internet. Reinicie o roteador/modem e tente o script 01_Resetar_Rede_Completo.
echo.
echo  Relatório completo salvo em:
echo  %REL%
start "" notepad "%REL%"

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

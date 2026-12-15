@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Ativar compartilhamento e descoberta de rede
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
echo   REDE - Ativar compartilhamento e descoberta de rede
echo ============================================================
echo.
echo  Resolve: PCs que não se enxergam na rede local, impressora
echo  compartilhada que não aparece, pasta compartilhada inacessível.
echo.
echo  As regras do firewall serão liberadas apenas para redes Privadas e de
echo  Domínio, nunca para redes públicas. Use somente em redes de confiança.
echo.
echo [1/3] Liberando Compartilhamento de Arquivos e Impressoras no firewall...
powershell -NoProfile -Command "Get-NetFirewallRule -Group '@FirewallAPI.dll,-28502' | Where-Object { $_.Profile -ne 'Public' } | Enable-NetFirewallRule"
echo [2/3] Liberando a Descoberta de Rede no firewall...
powershell -NoProfile -Command "Get-NetFirewallRule -Group '@FirewallAPI.dll,-32752' | Where-Object { $_.Profile -ne 'Public' } | Enable-NetFirewallRule"
echo [3/3] Ligando os serviços necessários...
for %%S in (FDResPub fdPHost SSDPSRV upnphost LanmanServer LanmanWorkstation) do (
    sc config %%S start= auto >nul 2>&1
    net start %%S >nul 2>&1
)
echo.
echo  Para a descoberta de rede funcionar, a rede atual precisa estar como PRIVADA.
echo.
choice /c SN /n /m "Definir as conexões atuais como Rede Privada? [S/N] "
if errorlevel 2 goto :fim
powershell -NoProfile -Command "Get-NetConnectionProfile | Set-NetConnectionProfile -NetworkCategory Private -ErrorAction SilentlyContinue"
echo.
echo  Concluído. Se ainda não aparecer, reinicie os dois computadores.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

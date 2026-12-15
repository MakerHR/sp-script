@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title REDE - Reset completo da rede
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
echo   REDE - Reset completo da rede
echo ============================================================
echo.
echo  Resolve: Wi-Fi conectado sem internet, erros de DNS, "Sem acesso à
echo  Internet", adaptador que não pega IP, navegador que não abre sites.
echo.
echo  Atenção: o reset do TCP/IP apaga configurações de IP fixo feitas
echo  manualmente (anote antes, se você usa IP fixo). As senhas de Wi-Fi
echo  salvas NÃO são apagadas.
echo.
choice /c SN /n /m "Continuar? [S/N] "
if errorlevel 2 goto :fim
echo.
echo [1/7] Liberando o IP atual...
ipconfig /release >nul
echo [2/7] Limpando o cache de DNS...
ipconfig /flushdns
echo [3/7] Limpando cache ARP e NetBIOS...
arp -d *
nbtstat -R >nul
nbtstat -RR >nul
echo [4/7] Reiniciando o Winsock...
netsh winsock reset
echo [5/7] Reiniciando a pilha TCP/IP...
netsh int ip reset
netsh int ipv6 reset
echo [6/7] Renovando o IP...
ipconfig /renew
echo [7/7] Registrando o DNS...
ipconfig /registerdns >nul
echo.
echo  Concluído. É necessário REINICIAR o computador para finalizar o reset.
echo.
choice /c SN /n /m "Reiniciar agora? [S/N] "
if errorlevel 2 goto :fim
shutdown /r /t 10 /c "Reinício para concluir o reset de rede"
echo.
echo  O computador reiniciará em 10 segundos. Para cancelar: shutdown /a

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

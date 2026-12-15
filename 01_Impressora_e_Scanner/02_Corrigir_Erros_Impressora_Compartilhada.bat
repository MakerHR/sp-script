@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title IMPRESSORA - Corrigir erros de impressora compartilhada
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
echo   IMPRESSORA - Corrigir erros de impressora compartilhada
echo ============================================================
echo.
echo  Corrige erros comuns ao conectar em impressora compartilhada na rede:
echo.
echo    0x0000011b            - O Windows não pode se conectar à impressora
echo    0x00000709            - Não foi possível definir como impressora padrão
echo    0x00000bcb / 0x0000007c - Falha ao instalar o driver da impressora
echo.
echo  ATENÇÃO: estes ajustes reduzem um pouco a segurança do spooler (a
echo  Microsoft endureceu essas regras de propósito). Use apenas em casa ou
echo  em rede de confiança. Rode no PC que vai se conectar e, se o erro
echo  continuar, também no PC que compartilha a impressora.
echo.
choice /c SN /n /m "Deseja aplicar os ajustes? [S/N] "
if errorlevel 2 goto :cancelar
echo.
echo [1/4] Desativando a exigência de criptografia RPC (erro 0x0000011b)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
echo.
echo [2/4] Liberando instalação de driver sem exigir administrador (erro 0x00000bcb)...
reg add "HKLM\Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v RestrictDriverInstallationToAdministrators /t REG_DWORD /d 0 /f
reg add "HKLM\Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v NoWarningNoElevationOnInstall /t REG_DWORD /d 1 /f
reg add "HKLM\Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v UpdatePromptSettings /t REG_DWORD /d 0 /f
echo.
echo [3/4] Corrigindo definição de impressora padrão (erro 0x00000709)...
reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\Windows" /v LegacyDefaultPrinterMode /t REG_DWORD /d 1 /f
echo.
echo [4/4] Reiniciando o spooler...
net stop spooler /y
net start spooler
echo.
echo  Concluído. Se o erro persistir, reinicie o computador e tente de novo.
goto :fim
:cancelar
echo.
echo  Nenhuma alteração foi feita.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

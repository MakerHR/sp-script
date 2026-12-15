@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title IMPRESSORA - Gerenciador de drivers de impressão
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
echo   IMPRESSORA - Gerenciador de drivers de impressão
echo ============================================================
echo.
echo  Vai abrir a janela "Propriedades do servidor de impressão".
echo.
echo    1. Clique na aba "Drivers".
echo    2. Selecione o driver com problema e clique em "Remover...".
echo    3. Marque "Remover driver e pacote de driver" e confirme.
echo    4. Reinicie o computador e instale o driver mais recente
echo       direto do site do fabricante da impressora.
echo.
start "" printui.exe /s /t2

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

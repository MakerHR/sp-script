@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title GAMES - Limpar cache dos launchers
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
echo   GAMES - Limpar cache dos launchers
echo ============================================================
echo.
echo  Limpa o cache do launcher escolhido. Resolve tela branca, loja que
echo  não carrega, launcher travado e downloads que não iniciam.
echo  Seus jogos instalados NÃO são apagados.
echo.
echo    [1] Steam
echo    [2] Epic Games Launcher
echo    [3] Ubisoft Connect
echo    [4] Battle.net (apaga também a configuração do Agent; pede novo login)
echo    [5] Steam + Epic + Ubisoft
echo    [0] Cancelar
echo.
choice /c 123450 /n /m "Opção: "
if errorlevel 6 goto :fim
if errorlevel 5 goto :todos
if errorlevel 4 goto :bnet
if errorlevel 3 goto :ubi
if errorlevel 2 goto :epic
call :f_steam
goto :fim
:epic
call :f_epic
goto :fim
:ubi
call :f_ubi
goto :fim
:bnet
call :f_bnet
goto :fim
:todos
call :f_steam
call :f_epic
call :f_ubi
echo.
echo  Concluído. Abra o launcher novamente.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

:f_steam
echo.
echo  Fechando a Steam...
taskkill /f /im steam.exe >nul 2>&1
taskkill /f /im steamwebhelper.exe >nul 2>&1
call :limpar "%LOCALAPPDATA%\Steam\htmlcache"
goto :eof

:f_epic
echo.
echo  Fechando a Epic Games...
taskkill /f /im EpicGamesLauncher.exe >nul 2>&1
taskkill /f /im EpicWebHelper.exe >nul 2>&1
for /d %%D in ("%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache*") do call :limpar "%%~D"
goto :eof

:f_ubi
echo.
echo  Fechando o Ubisoft Connect...
taskkill /f /im UbisoftConnect.exe >nul 2>&1
taskkill /f /im upc.exe >nul 2>&1
taskkill /f /im UplayWebCore.exe >nul 2>&1
call :limpar "%LOCALAPPDATA%\Ubisoft Game Launcher\cache"
call :limpar "%ProgramFiles(x86)%\Ubisoft\Ubisoft Game Launcher\cache"
goto :eof

:f_bnet
echo.
echo  Fechando a Battle.net...
taskkill /f /im Battle.net.exe >nul 2>&1
taskkill /f /im Agent.exe >nul 2>&1
call :limpar "%ProgramData%\Battle.net"
call :limpar "%ProgramData%\Blizzard Entertainment"
echo.
echo  Concluído. Abra a Battle.net e faça login novamente.
goto :eof

:limpar
if not exist "%~1" goto :eof
echo   Limpando: %~1
del /q /f /s "%~1\*" >nul 2>&1
for /d %%X in ("%~1\*") do rd /s /q "%%X" >nul 2>&1
goto :eof

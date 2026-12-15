@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title GAMES - Instalar/reparar Visual C++, DirectX e .NET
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
echo   GAMES - Instalar/reparar Visual C++, DirectX e .NET
echo ============================================================
echo.
echo  Resolve: erros de "DLL não encontrada" (MSVCP140.dll, VCRUNTIME140.dll,
echo  d3dx9_43.dll, xinput1_3.dll...) e jogos que fecham ao abrir.
echo.
where winget >nul 2>&1
if errorlevel 1 goto :sem_winget
echo  Isso baixa os instaladores oficiais da Microsoft. É preciso internet.
echo  Mensagens como "já instalado" ou "nenhuma atualização" são normais.
echo.
echo [1/3] Visual C++ Redistributable (2010 a 2015+, x86 e x64)...
for %%V in (2010 2012 2013 2015+) do (
    for %%A in (x86 x64) do (
        echo   - Visual C++ %%V %%A
        winget install -e --id Microsoft.VCRedist.%%V.%%A --silent --accept-package-agreements --accept-source-agreements
    )
)
echo.
echo [2/3] DirectX End-User Runtime...
winget install -e --id Microsoft.DirectX --silent --accept-package-agreements --accept-source-agreements
echo.
echo [3/3] .NET Desktop Runtime...
for %%N in (6 8) do (
    echo   - .NET Desktop Runtime %%N
    winget install -e --id Microsoft.DotNet.DesktopRuntime.%%N --silent --accept-package-agreements --accept-source-agreements
)
echo.
echo  Concluído. Reinicie o computador e teste o jogo novamente.
goto :fim
:sem_winget
echo  O winget não foi encontrado neste computador.
echo  Abra a Microsoft Store, procure por "Instalador de Aplicativo" e
echo  atualize. Depois rode este script de novo.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

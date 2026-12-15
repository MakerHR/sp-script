@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
mode con: cols=100 lines=38 >nul 2>&1
title SP SCRIPT :: Windows Repair Toolkit
cd /d "%~dp0"
set "RAIZ=%~dp0"

rem ------------------------------------------------------------
rem  INTRO=1 mostra a sequencia de inicializacao (cerca de 2 s).
rem  Troque para 0 para abrir o menu direto.
rem ------------------------------------------------------------
set "INTRO=1"

set "MODO=USER"
fltmc >nul 2>&1
if not errorlevel 1 set "MODO=ADMIN"

color 0A

rem ---- cores ANSI (Windows 10 1703 ou mais novo); senao, modo simples ----
set "BUILD=0"
for /f "tokens=2 delims=[]" %%v in ('ver') do for /f "tokens=4 delims=. " %%b in ("%%v") do set "BUILD=%%b"
set "ESC="
if %BUILD% geq 15063 for /f %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
if defined ESC call :cores
set "cModo=!cVerde!"
if "!MODO!"=="ADMIN" set "cModo=!cAmar!"

rem ---- so pastas cujo nome comeca com numero viram categoria ----
set "total=0"
for /d %%D in ("%RAIZ%*") do (
    set "nome=%%~nxD"
    set "ok="
    for %%N in (0 1 2 3 4 5 6 7 8 9) do if "!nome:~0,1!"=="%%N" set "ok=1"
    if defined ok for %%F in ("%%~fD\*.bat") do set /a total+=1
)

if "!INTRO!"=="1" call :intro

:menu_principal
title SP SCRIPT :: Windows Repair Toolkit
cls
call :logo
echo.
echo   !cVerde![!cRst! !cBranco!CATEGORIAS!cRst! !cVerde!]!cRst!
echo.
for /l %%i in (1,1,99) do set "pasta%%i="
set "nc=0"
for /d %%D in ("%RAIZ%*") do (
    set "nome=%%~nxD"
    set "ok="
    for %%N in (0 1 2 3 4 5 6 7 8 9) do if "!nome:~0,1!"=="%%N" set "ok=1"
    if defined ok (
        set /a nc+=1
        set "pasta!nc!=%%~fD"
        if "!nome:~2,1!"=="_" set "nome=!nome:~3!"
        set "nome=!nome:_= !"
        set "cnt=0"
        for %%F in ("%%~fD\*.bat") do set /a cnt+=1
        set "num=  !nc!"
        set "rotulo=!nome!                                    "
        echo     !cCiano![!num:~-2!]!cRst! !cBranco!!rotulo:~0,34!!cRst! !cCinza!!cnt! scripts!cRst!
    )
)
echo.
echo     !cVerm![ 0]!cRst! !cCinza!sair!cRst!
echo.
echo !cVerdeE!  ┌──(!cVerde!sp@script!cVerdeE!)-[!cCiano!~!cVerdeE!]!cRst!
<nul set /p "=!cVerdeE!  └─!cVerde!$ !cRst!"
set "op="
set /p "op="
if "!op!"=="0" goto :sair
if not defined pasta!op! goto :menu_principal
set "PASTA=!pasta%op%!"
for %%P in ("!PASTA!") do set "NOMEPASTA_RAW=%%~nxP"

:menu_pasta
cls
set "NOMEPASTA=!NOMEPASTA_RAW!"
if "!NOMEPASTA:~2,1!"=="_" set "NOMEPASTA=!NOMEPASTA:~3!"
set "NOMEPASTA=!NOMEPASTA:_= !"
title SP SCRIPT :: !NOMEPASTA!
set "n=0"
for %%F in ("!PASTA!\*.bat") do set /a n+=1
echo.
echo !cVerdeE!  ┌─[!cCiano! SP SCRIPT !cVerdeE!]─[!cVerde! !NOMEPASTA! !cVerdeE!]!cRst!
echo !cVerdeE!  │!cRst! !cCinza!mode:!cModo!!MODO!!cCinza!   scripts:!cVerde!!n!!cRst!
echo !cVerdeE!  └──────────────────────────────────────────────────────────!cRst!
echo.
for /l %%i in (1,1,99) do (
    set "arq%%i="
    set "nm%%i="
)
set "i=0"
for %%F in ("!PASTA!\*.bat") do (
    set /a i+=1
    set "arq!i!=%%~fF"
    set "nome=%%~nF"
    set "nome=!nome:_= !"
    set "nm!i!=!nome!"
    set "adm="
    findstr /m /c:"-Verb RunAs" "%%~fF" >nul 2>&1 && set "adm= !cAmar![ADMIN]!cRst!"
    set "num=  !i!"
    echo     !cCiano![!num:~-2!]!cRst! !cBranco!!nome!!cRst!!adm!
)
if "!n!"=="0" echo     !cCinza!nenhum script nesta pasta!cRst!
echo.
echo     !cVerm![ 0]!cRst! !cCinza!voltar!cRst!      !cAmar![ADMIN]!cRst! !cCinza!= pede permissão de administrador!cRst!
echo.
echo !cVerdeE!  ┌──(!cVerde!sp@script!cVerdeE!)-[!cCiano!~/!NOMEPASTA_RAW!!cVerdeE!]!cRst!
<nul set /p "=!cVerdeE!  └─!cVerde!$ !cRst!"
set "sel="
set /p "sel="
if "!sel!"=="0" goto :menu_principal
if not defined arq!sel! goto :menu_pasta
cls
echo.
echo   !cAmar![ EXEC ]!cRst! !cBranco!!nm%sel%!!cRst!
echo.
call "!arq%sel%!"
goto :menu_pasta

:sair
cls
echo.
echo   !cVerdeE![ .. ]!cRst! encerrando sessão...
echo   !cVerde![ OK ]!cRst! até a próxima.   !cCinza!SP SCRIPT :: stay sharp!cRst!
echo.
color
exit /b

rem ============================================================
:cores
set "cRst=%ESC%[0m"
set "cVerde=%ESC%[92m"
set "cVerdeE=%ESC%[32m"
set "cCiano=%ESC%[96m"
set "cCianoE=%ESC%[36m"
set "cCinza=%ESC%[90m"
set "cVerm=%ESC%[91m"
set "cAmar=%ESC%[93m"
set "cBranco=%ESC%[97m"
set "cL1=%ESC%[96m"
set "cL2=%ESC%[96m"
set "cL3=%ESC%[92m"
set "cL4=%ESC%[92m"
set "cL5=%ESC%[32m"
set "cL6=%ESC%[32m"
goto :eof

:intro
cls
echo.
echo   !cVerdeE![ .. ]!cRst! !cCinza!inicializando SP SCRIPT kernel interface!cRst!
echo   !cVerdeE![ .. ]!cRst! !cCinza!carregando módulos de reparo!cRst!
echo   !cVerdeE![ .. ]!cRst! !cCinza!verificando privilégios!cRst!
ping -n 2 127.0.0.1 >nul
cls
echo.
echo   !cVerde![ OK ]!cRst! kernel interface ........ !cCiano!pronto!cRst!
echo   !cVerde![ OK ]!cRst! módulos de reparo ....... !cCiano!!total! carregados!cRst!
echo   !cVerde![ OK ]!cRst! privilégios ............. !cModo!!MODO!!cRst!
echo   !cAmar![ :: ]!cRst! iniciando interface...
ping -n 2 127.0.0.1 >nul
goto :eof

:logo
echo.
echo !cL1!   ███████╗██████╗     ███████╗ ██████╗██████╗ ██╗██████╗ ████████╗!cRst!
echo !cL2!   ██╔════╝██╔══██╗    ██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝!cRst!
echo !cL3!   ███████╗██████╔╝    ███████╗██║     ██████╔╝██║██████╔╝   ██║!cRst!
echo !cL4!   ╚════██║██╔═══╝     ╚════██║██║     ██╔══██╗██║██╔═══╝    ██║!cRst!
echo !cL5!   ███████║██║         ███████║╚██████╗██║  ██║██║██║        ██║!cRst!
echo !cL6!   ╚══════╝╚═╝         ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝╚═╝        ╚═╝!cRst!
echo !cVerdeE!   ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░!cRst!
echo !cBranco!   W I N D O W S   R E P A I R   T O O L K I T   !cCinza!::!cVerde!  v2!cRst!
echo !cCinza!   user!cRst!:!cCiano!!USERNAME!!cRst!   !cCinza!host!cRst!:!cCiano!!COMPUTERNAME!!cRst!   !cCinza!mode!cRst!:!cModo!!MODO!!cRst!   !cCinza!modules!cRst!:!cVerde!!total!!cRst!
echo !cVerdeE!   ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░!cRst!
goto :eof

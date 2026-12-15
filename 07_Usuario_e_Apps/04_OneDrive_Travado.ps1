#requires -Version 5.1
# OneDrive fica processando alterações e não sincroniza
# Executa o reset do cliente local e volta a iniciá-lo. O cliente reavalia as pastas sincronizadas.
# Teste: Crie um arquivo de teste na pasta correta e confira no OneDrive web.
$ErrorActionPreference='Stop'

$alvos=foreach ($raiz in @($env:LOCALAPPDATA,$env:ProgramFiles,${env:ProgramFiles(x86)})) {
    if ($raiz) {
        if ($raiz -eq $env:LOCALAPPDATA) { Join-Path $raiz 'Microsoft\OneDrive\OneDrive.exe' }
        else { Join-Path $raiz 'Microsoft OneDrive\OneDrive.exe' }
    }
}
$exe=$alvos | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
if (!$exe) { throw 'Cliente desktop OneDrive não localizado.' }
if ((Read-Host 'Redefinir o OneDrive? Vale para TODAS as contas deste usuário (pessoal e trabalho/escola). Nenhum arquivo é apagado, mas será preciso escolher as pastas de novo. [S/N]') -ne 'S') { return }
$p=Start-Process $exe -ArgumentList '/reset' -Wait -PassThru
if ($p.ExitCode -ne 0) { throw "Reset retornou $($p.ExitCode)." }
Write-Host 'Reset enviado. Aguardando o OneDrive reiniciar sozinho (30 segundos)...'
Start-Sleep -Seconds 30
$rodando=Get-Process -Name 'OneDrive' -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId
if (!$rodando) { Write-Host 'O OneDrive não reiniciou sozinho. Iniciando agora.'; Start-Process $exe }
Write-Host 'Confira a conta, as pastas e a sincronização de um arquivo.'

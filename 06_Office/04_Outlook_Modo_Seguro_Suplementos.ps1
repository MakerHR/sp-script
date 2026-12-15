#requires -Version 5.1
# Outlook clássico trava na abertura depois de instalar um suplemento
# Abre o Outlook clássico em modo seguro para acessar o gerenciador de suplementos.
# Teste: Se abrir, desative o suplemento suspeito em Arquivo > Opções > Suplementos > COM e reabra normalmente.
$ErrorActionPreference='Stop'
if (Get-Process -Name 'OUTLOOK' -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId) { throw 'Salve o trabalho e feche OUTLOOK antes de prosseguir.' }

$nomes=@('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\OUTLOOK.exe','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths\OUTLOOK.exe')
$bin=$null
foreach ($chave in $nomes) {
    if (Test-Path -LiteralPath $chave) {
        $valor=(Get-Item -LiteralPath $chave).GetValue('')
        if ($valor -and (Test-Path -LiteralPath $valor -PathType Leaf)) { $bin=$valor; break }
    }
}
if (-not $bin) { throw 'Aplicativo desktop não localizado em App Paths.' }
Start-Process -FilePath $bin -ArgumentList '/safe'
Write-Host 'Se abrir, use Arquivo > Opções > Suplementos > Suplementos COM > Ir. Desmarque um por vez e repita o teste em modo normal.'

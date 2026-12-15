#requires -Version 5.1
# Word inicia com erro ou documento novo sai com estilos quebrados
# Renomeia Normal.dotm e deixa o Word gerar um novo modelo. Oferece restauração do anterior.
# Teste: Abra o Word e crie um documento em branco.
$ErrorActionPreference='Stop'
if (Get-Process -Name 'WINWORD' -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId) { throw 'Salve o trabalho e feche WINWORD antes de prosseguir.' }

$p=Join-Path $env:APPDATA 'Microsoft\Templates\Normal.dotm'
$b=$p+'.SP-original'
if (Test-Path -LiteralPath $b) {
    if ((Read-Host 'Restaurar o modelo guardado? O atual ficará ao lado com sufixo único. [S/N]') -ne 'S') { return }
    if (Test-Path -LiteralPath $p) { [IO.File]::Move($p,$p+'.SP-'+[guid]::NewGuid().ToString('N')) }
    [IO.File]::Move($b,$p)
} else {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw 'Normal.dotm ausente no caminho padrão deste usuário.' }
    if ((Read-Host 'Guardar Normal.dotm e usar modelo padrão na próxima abertura? [S/N]') -ne 'S') { return }
    [IO.File]::Move($p,$b)
}
Write-Host 'Abra o Word e crie um documento em branco.'

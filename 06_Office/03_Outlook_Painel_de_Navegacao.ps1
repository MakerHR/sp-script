#requires -Version 5.1
# Outlook clássico acusa que não consegue abrir a janela
# Recria o painel de navegação do perfil atual. As personalizações desse painel podem ser redefinidas.
# Teste: Confira se o perfil abre e as pastas de e-mail aparecem.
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
if ((Read-Host 'Recriar o painel do Outlook clássico e abrir o programa? [S/N]') -ne 'S') { return }
Start-Process -FilePath $bin -ArgumentList '/resetnavpane'

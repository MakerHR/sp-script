#requires -Version 5.1
# Excel abre uma pasta de trabalho indesejada ou trava logo ao iniciar
# Isola um arquivo escolhido do XLSTART deste usuário. Permite repor o arquivo pelo mesmo script.
# Teste: Reabra o Excel normalmente e confira se o sintoma desapareceu.
$ErrorActionPreference='Stop'
if (Get-Process -Name 'EXCEL' -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId) { throw 'Salve o trabalho e feche EXCEL antes de prosseguir.' }

$xl=Join-Path $env:APPDATA 'Microsoft\Excel\XLSTART'
$reserva=Join-Path $env:APPDATA 'Microsoft\Excel\SP-XLSTART-guardados'
Write-Host 'Obs.: este script trata apenas o XLSTART deste usuário.'
$alt=(Get-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Office\16.0\Excel\Options' -Name AltStartup -ErrorAction SilentlyContinue).AltStartup
if ($alt) { Write-Host "Há também uma pasta alternativa de inicialização configurada: $alt (confira-a manualmente)." }
$acao=Read-Host '1 = isolar um arquivo; 2 = devolver um arquivo; Enter sai'
if ($acao -eq '1') { $de=$xl; $para=$reserva }
elseif ($acao -eq '2') { $de=$reserva; $para=$xl }
else { return }
if (-not [IO.Directory]::Exists($de)) { Write-Host "Pasta ausente: $de"; return }
$itens=@(Get-ChildItem -File -LiteralPath $de -Force)
if (!$itens.Count) { Write-Host 'Nenhum arquivo nessa pasta.'; return }
for ($i=0;$i -lt $itens.Count;$i++) { Write-Host ($i+1) $itens[$i].Name }
[int]$n=0
if (-not [int]::TryParse((Read-Host 'Número para mover (Enter sai)'),[ref]$n) -or $n -lt 1 -or $n -gt $itens.Count) { return }
[void][IO.Directory]::CreateDirectory($para)
$arq=$itens[$n-1]
$destino=Join-Path $para $arq.Name
if (Test-Path -LiteralPath $destino) { throw "Já existe um arquivo chamado $($arq.Name) em $para. Renomeie ou remova um deles antes." }
[IO.File]::Move($arq.FullName,$destino)
Write-Host "Movido para $para. Reabra o Excel."

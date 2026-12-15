#requires -Version 5.1
#requires -RunAsAdministrator
# Microsoft Print to PDF sumiu da lista de impressoras
# Habilita o recurso e recria a fila local quando há driver e porta compatíveis.
# Teste: No Bloco de Notas, imprima uma página e abra o PDF salvo.
$ErrorActionPreference='Stop'

$f='Printing-PrintToPDFServices-Features'
$estado=Get-WindowsOptionalFeature -Online -FeatureName $f
if ($estado.State -ne 'Enabled') {
    $r=Enable-WindowsOptionalFeature -Online -FeatureName $f -All -NoRestart
    if ($r.RestartNeeded) { Write-Warning 'Reinicie e repita para conferir a fila.'; return }
}
if ((Get-Service Spooler).Status -ne 'Running') { Start-Service Spooler }
$driver='Microsoft Print To PDF'
$filas=@(Get-Printer | Where-Object DriverName -eq $driver)
if (!$filas.Count) {
    if (-not (Get-PrinterDriver | Where-Object Name -eq $driver)) { Add-PrinterDriver -Name $driver }
    if (-not (Get-PrinterPort | Where-Object Name -eq 'PORTPROMPT:')) { throw 'Porta PORTPROMPT: indisponível. Confira o componente de impressão desta edição.' }
    Add-Printer -Name 'Microsoft Print to PDF' -DriverName $driver -PortName 'PORTPROMPT:'
}
Get-Printer | Where-Object DriverName -eq $driver | Format-Table Name,DriverName,PortName
Write-Host 'Imprima pelo Bloco de Notas e abra o PDF resultante.'

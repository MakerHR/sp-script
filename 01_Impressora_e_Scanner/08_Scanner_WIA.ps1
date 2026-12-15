#requires -Version 5.1
#requires -RunAsAdministrator
# Multifuncional imprime mas o scanner não aparece em aplicativos WIA
# Inicia ou reinicia o serviço WIA e enumera scanners pelo próprio WIA.
# Teste: Digitalize uma folha pelo aplicativo usado pelo cliente.
$ErrorActionPreference='Stop'

$s=Get-Service stisvc
if ((Read-Host 'Feche digitalizações em andamento. Reiniciar ou iniciar WIA? [S/N]') -ne 'S') { return }
if ($s.Status -eq 'Stopped') { Start-Service stisvc } else { Restart-Service stisvc }
$dm=New-Object -ComObject WIA.DeviceManager
$scanners=@($dm.DeviceInfos | Where-Object Type -eq 1)
Write-Host "$($scanners.Count) scanner(s) listado(s) pelo WIA."
foreach ($scanner in $scanners) {
    try { $nome=$scanner.Properties.Item('Name').Value } catch { $nome='(sem nome)' }
    Write-Host " - $nome [$($scanner.DeviceID)]"
}
if (!$scanners.Count) { Write-Host 'Confira driver WIA do fabricante e conexão USB/rede. Equipamento somente TWAIN precisa do aplicativo compatível.' }

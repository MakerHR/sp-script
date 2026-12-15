#requires -Version 5.1
# O teclado só aceita teclas seguradas ou ignora toques curtos
# Desliga Teclas de Filtragem pelo Windows e verifica o estado aplicado.
# Teste: Abra o Bloco de Notas e digite letras curtas e repetidas.
$ErrorActionPreference='Stop'

if (-not ('SPFiltro' -as [type])) {
Add-Type @'
using System;
using System.Runtime.InteropServices;
public static class SPFiltro {
  [StructLayout(LayoutKind.Sequential)]
  public struct Config { public uint size, flags, wait, delay, repeat, bounce; }
  [DllImport("user32.dll", SetLastError=true)]
  public static extern bool SystemParametersInfo(uint action,uint param,ref Config data,uint update);
}
'@
}
$c=New-Object 'SPFiltro+Config'
$c.size=[Runtime.InteropServices.Marshal]::SizeOf($c)
if (-not [SPFiltro]::SystemParametersInfo(0x32,$c.size,[ref]$c,0)) { throw 'Leitura do estado falhou.' }
if (-not ($c.flags -band 1)) { Write-Host 'Teclas de Filtragem já estão desligadas.'; return }
if ((Read-Host 'Teclas de Filtragem estão ativas. Desligar neste perfil? [S/N]') -ne 'S') { return }
$c.flags=$c.flags -band ([uint32]::MaxValue - 1)
if (-not [SPFiltro]::SystemParametersInfo(0x33,$c.size,[ref]$c,3)) { throw 'O Windows recusou a alteração.' }
if (-not [SPFiltro]::SystemParametersInfo(0x32,$c.size,[ref]$c,0) -or ($c.flags -band 1)) { throw 'Alteração não confirmada.' }
Write-Host 'Filtro desligado. Teste no Bloco de Notas.'
if ($c.flags -band 4) {
    if ((Read-Host 'O atalho (segurar o Shift direito por 8 segundos) pode ligar o filtro de novo. Desativar o atalho também? [S/N]') -eq 'S') {
        $c.flags=$c.flags -band ([uint32]::MaxValue - 4)
        if (-not [SPFiltro]::SystemParametersInfo(0x33,$c.size,[ref]$c,3)) { throw 'O Windows recusou a alteração do atalho.' }
        Write-Host 'Atalho desativado.'
    }
}

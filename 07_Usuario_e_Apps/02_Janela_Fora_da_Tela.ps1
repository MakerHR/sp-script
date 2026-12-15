#requires -Version 5.1
# Um programa fica na barra de tarefas mas a janela sumiu após tirar o segundo monitor
# Traz a janela escolhida para a área útil do monitor principal.
# Teste: Confirme que a janela voltou e pode ser movida pelo usuário.
$ErrorActionPreference='Stop'

Add-Type -AssemblyName System.Windows.Forms
if (-not ('SPJanela' -as [type])) {
Add-Type @'
using System;
using System.Runtime.InteropServices;
public static class SPJanela {
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int cmd);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll",SetLastError=true)] public static extern bool SetWindowPos(IntPtr h,IntPtr after,int x,int y,int w,int height,uint flags);
}
'@
}
$idSessao=(Get-Process -Id $PID).SessionId
$j=@(Get-Process | Where-Object { $_.SessionId -eq $idSessao -and $_.MainWindowHandle -ne 0 -and $_.MainWindowTitle })
for ($i=0;$i -lt $j.Count;$i++) { Write-Host ($i+1) $j[$i].MainWindowTitle }
[int]$n=0
if (-not [int]::TryParse((Read-Host 'Janela para trazer de volta'),[ref]$n) -or $n -lt 1 -or $n -gt $j.Count) { return }
$h=$j[$n-1].MainWindowHandle
$area=[Windows.Forms.Screen]::PrimaryScreen.WorkingArea
[void][SPJanela]::ShowWindow($h,9)
if (-not [SPJanela]::SetWindowPos($h,[IntPtr]::Zero,($area.X+16),($area.Y+16),0,0,5)) { throw 'O Windows não permitiu mover essa janela. Se o programa estiver como administrador, rode este script como administrador.' }
[void][SPJanela]::SetForegroundWindow($h)

#requires -Version 5.1
# O Windows 11 mostra um menu de botão direito reduzido e esconde comandos em "Mostrar mais opções"
# Liga ou desliga o menu de contexto clássico (estilo Windows 10) para o usuário atual e reinicia o Explorer.
# Teste: Botão direito em um arquivo; o menu completo deve aparecer direto, sem "Mostrar mais opções".
$ErrorActionPreference='Stop'

if ([int](Get-CimInstance Win32_OperatingSystem).BuildNumber -lt 22000) { throw 'Este ajuste é só para o Windows 11.' }

# Builds recentes do Windows 11 (25H2/26H2 com as atualizações de fim de 2026) exigem as DUAS chaves.
# Em builds mais antigas a segunda chave é inofensiva.
$chaves='{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}','{51668040-5e31-4023-bbe3-149163bd80f1}'
$hkcu=[Microsoft.Win32.Registry]::CurrentUser

function Estado {
    $todas=$true
    foreach ($c in $chaves) {
        $k=$hkcu.OpenSubKey("Software\Classes\CLSID\$c\InprocServer32")
        if ($k) { $k.Close() } else { $todas=$false }
    }
    return $todas
}

Write-Host ('Menu clássico: ' + $(if (Estado) { 'ATIVADO' } else { 'desativado (menu novo do Windows 11)' }))
$op=Read-Host '1 = ativar o menu clássico; 2 = voltar ao menu novo; Enter sai'
if ($op -eq '1') {
    foreach ($c in $chaves) {
        $k=$hkcu.CreateSubKey("Software\Classes\CLSID\$c\InprocServer32")
        try { $k.SetValue('','',[Microsoft.Win32.RegistryValueKind]::String) } finally { $k.Close() }
    }
}
elseif ($op -eq '2') {
    foreach ($c in $chaves) { $hkcu.DeleteSubKeyTree("Software\Classes\CLSID\$c",$false) }
}
else { return }

if ((Estado) -ne ($op -eq '1')) { throw 'Alteração não confirmada no registro.' }
Write-Host 'Registro atualizado. O Explorer precisa reiniciar para aplicar.'
if ((Read-Host 'Reiniciar o Explorer agora? Janelas de pasta abertas serão fechadas. [S/N]') -eq 'S') {
    $sessao=(Get-Process -Id $PID).SessionId
    Get-Process -Name explorer -ErrorAction SilentlyContinue | Where-Object SessionId -eq $sessao | Stop-Process -Force
    Start-Sleep -Seconds 3
    if (-not (Get-Process -Name explorer -ErrorAction SilentlyContinue | Where-Object SessionId -eq $sessao)) { Start-Process explorer.exe }
}
Write-Host 'Teste o botão direito em um arquivo. Se o menu não mudou, saia e entre de novo no Windows.'
Write-Host 'A Microsoft pode alterar isso em futuras atualizações. Enquanto isso, Shift + botão direito abre o menu completo.'

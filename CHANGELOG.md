# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e versionamento [SemVer](https://semver.org/lang/pt-BR/).

## [2.0.0] - 2026-12-15

### Adicionado
- Menu `INICIAR.bat` em estilo terminal: logo SP SCRIPT, cores ANSI, prompt estilo Kali, contadores e tag `[ADMIN]`.
- Categoria **06_Office**: Word (Normal.dotm), Excel (XLSTART), Outlook (painel de navegação e modo seguro).
- Categoria **07_Usuario_e_Apps**: área de transferência remota (RDP), janela fora da tela, miniaturas, OneDrive, Loja, Fotos/Calculadora, proxy esquecido, filtro de teclas, "Enviar para" ZIP.
- Impressora e scanner: restaurar Microsoft Print to PDF, fixar impressora padrão, reconectar fila do servidor, serviço WIA do scanner.
- Sistema: habilitar .NET Framework 3.5.
- Windows 11: **Visualizador de Fotos clássico** e **menu de contexto clássico** (com as duas chaves exigidas pelos builds recentes).

### Alterado
- O menu não exige mais administrador ao abrir; cada script pede permissão apenas quando precisa.
- O menu lista apenas pastas cujo nome começa com número.
- Launchers dos scripts PowerShell usam `-ExecutionPolicy Bypass` apenas no processo, aguardam a elevação e avisam quando um script de perfil roda como administrador.
- Pasta `01_Impressora` renomeada para `01_Impressora_e_Scanner`.

### Corrigido
- Vários ajustes de robustez nos scripts PowerShell importados (conflito de nome no XLSTART, `Add-Type` repetido, espera após reset do OneDrive, aviso correto de que o reset vale para todas as contas, checagem de política de miniaturas, entre outros).

## [1.0.0]

### Adicionado
- Primeira versão do pack: 24 scripts em Impressora, Rede, Games, Sistema e Áudio/Bluetooth.

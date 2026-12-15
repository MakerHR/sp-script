# Contribuindo

Obrigado por querer ajudar! Este guia explica como adicionar ou corrigir scripts sem quebrar o menu.

## Antes de começar

- Abra uma [issue](../../issues/new/choose) descrevendo o problema que o script resolve.
- Teste em **máquina virtual** (Windows 10 e 11, se possível).
- Um script = um problema. Prefira scripts curtos, claros e reversíveis.

## Estrutura e nomes

- Cada categoria é uma pasta que **começa com número**: `08_Minhas_Ferramentas/`.
- Scripts: `NN_Nome_Com_Underscores.bat`. O menu troca `_` por espaço.
- Scripts em PowerShell vêm em par: `Nome.bat` (launcher) + `Nome.ps1` (lógica).
- Pastas sem número no início (como `.github/` e `assets/`) são ignoradas pelo menu.

## Codificação (importante)

| Tipo | Codificação | Quebra de linha |
|---|---|---|
| `.bat` | UTF-8 **sem BOM** | **CRLF** |
| `.ps1` | UTF-8 **com BOM** | **CRLF** |

- Com LF puro, `goto` e labels podem falhar no `cmd`. O `.gitattributes` impede que o Git converta as quebras de linha, mas confira no seu editor.
- Sem BOM nos `.ps1`, os acentos quebram no Windows PowerShell 5.1.
- O editor web do GitHub (lápis) pode alterar BOM e quebras de linha; por segurança, evite. Edite localmente (VS Code, Notepad++) e envie o arquivo de novo.

## Regras para scripts `.bat`

- Comece com `@echo off` e `setlocal EnableExtensions DisableDelayedExpansion`.
- Use `chcp 65001 >nul` se imprimir acentos.
- Não use `!` no texto (a menos que o script use expansão atrasada) nem `(`/`)` dentro de `echo` em blocos `( ... )`.
- `echo` com `>`, `<`, `|` ou `&` precisa de `^` antes (ou evite).
- Peça administrador **só quando necessário**. Copie o cabeçalho de elevação de um script existente.
- Scripts que agem no **perfil do usuário** (HKCU, `%APPDATA%`, apps, sessão) **não devem** elevar.

## Regras para scripts `.ps1`

- `#requires -Version 5.1` e `$ErrorActionPreference='Stop'` no início.
- Comentário de cabeçalho: problema, o que faz, como testar.
- Peça confirmação antes de mudar algo sensível e **verifique o resultado** depois.
- Prefira `-LiteralPath`, evite alterações globais e ofereça como desfazer quando possível.
- Se usar `Add-Type`, proteja contra execução repetida: `if (-not ('Tipo' -as [type])) { Add-Type ... }`.

## Pull Request

1. Faça um fork e crie um branch: `git checkout -b novo-script-xyz`.
2. Atualize o `CHANGELOG.md` (seção *Não lançado*).
3. Preencha o checklist do modelo de PR.
4. Descreva em qual versão do Windows você testou.

<div align="center">

<img src="assets/social-preview.png" alt="SP Script - Windows Repair Toolkit" width="100%">

# SP Script · Windows Repair Toolkit

**Kit de reparo para Windows 10 e 11 com 44 scripts em um menu interativo estilo terminal.**
Impressora, rede, games, Office, OneDrive, sistema, áudio e mais, tudo em `.bat` e PowerShell.

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6)
![Linguagem](https://img.shields.io/badge/linguagem-Batch%20%2B%20PowerShell-4EAA25)
![Scripts](https://img.shields.io/badge/scripts-44-00E5FF)
![License](https://img.shields.io/badge/licen%C3%A7a-MIT-blue)

[**⬇️ Baixar a última versão**](../../releases/latest) · [Reportar problema](../../issues/new/choose) · [Sugerir script](../../issues/new/choose)

</div>

---

## O que é

Uma caixa de ferramentas para quem faz suporte, manutenção ou só quer resolver os problemas
mais comuns do Windows sem caçar tutorial. Cada script resolve **um problema específico**, mostra o que
vai fazer antes de agir e, nos ajustes mais sensíveis, pede confirmação.

Foi pensado para rodar direto de um **pendrive**: sem instalador, sem dependências, só texto
que você pode abrir no Bloco de Notas e conferir.

## Destaques

- 🖥️ **Menu interativo** com logo, cores ANSI, contadores e a tag `[ADMIN]` nos scripts que pedem permissão.
- 🗂️ **Organizado por categoria**: uma pasta por tema, um script por problema.
- 🔁 **Menu automático**: crie uma pasta `08_Minhas_Ferramentas/` com seus `.bat` e ela aparece sozinha.
- 🛡️ **Cuidado por padrão**: aviso na tela antes de mexer em registro, firewall ou rede, confirmação `[S/N]` nos ajustes mais sensíveis e criação de ponto de restauração em um clique.
- 👤 **Separa sistema de perfil do usuário**: scripts de Office, OneDrive, Loja etc. rodam *sem* administrador, para consertar o perfil certo.
- 🪟 **Extras do Windows 11**: Visualizador de Fotos clássico e menu de contexto completo.

## Prévia

```text
   ███████╗██████╗     ███████╗ ██████╗██████╗ ██╗██████╗ ████████╗
   ██╔════╝██╔══██╗    ██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝
   ███████╗██████╔╝    ███████╗██║     ██████╔╝██║██████╔╝   ██║
   ╚════██║██╔═══╝     ╚════██║██║     ██╔══██╗██║██╔═══╝    ██║
   ███████║██║         ███████║╚██████╗██║  ██║██║██║        ██║
   ╚══════╝╚═╝         ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝╚═╝        ╚═╝
   ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░
   W I N D O W S   R E P A I R   T O O L K I T   ::  v2
   user:sp   host:PC-BANCADA   mode:USER   modules:44
   ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░

   [ CATEGORIAS ]

     [ 1] Impressora e Scanner               8 scripts
     [ 2] Rede                               7 scripts
     [ 3] Games                              5 scripts
     [ 4] Sistema                            7 scripts
     [ 5] Audio e Bluetooth                  2 scripts
     [ 6] Office                             4 scripts
     [ 7] Usuario e Apps                     11 scripts

     [ 0] sair

  ┌──(sp@script)-[~]
  └─$ 
```

> A prévia acima é uma representação em texto. No terminal o logo tem degradê de ciano para verde e as cores aparecem em destaque.

## Como usar

1. Vá em [**Releases**](../../releases/latest) e baixe o `Pack_Reparos_Windows_v2.zip`.
2. **Extraia o ZIP inteiro** (não rode de dentro do ZIP).
3. Dê dois cliques em **`INICIAR.bat`** e escolha a categoria e o script.
4. Se um script precisar de administrador, ele mesmo pede a permissão (janela do UAC).

> 💡 **Antes de tudo**, rode `04_Sistema\00_Criar_Ponto_de_Restauracao.bat`. Assim qualquer alteração pode ser desfeita.

Você também pode abrir qualquer `.bat` direto pela pasta, sem passar pelo menu.

## Requisitos

| Item | Detalhe |
|---|---|
| Sistema | Windows 10 (1703 ou mais novo) ou Windows 11. Em versões antigas o menu abre em modo simples, sem cores. |
| PowerShell | 5.1, que já vem no Windows. Os scripts `.ps1` são chamados pelos `.bat` com `-ExecutionPolicy Bypass` apenas no processo, sem mudar a política da máquina. |
| Fonte do console | Consolas ou Cascadia Mono, para o logo aparecer certo. O Terminal do Windows é o ideal. |
| Específicos | Scripts de Office pedem Office clássico instalado. O de runtimes dos games usa o `winget`. Os dois do Windows 11 só funcionam no Windows 11. |

## Scripts

### 01 · Impressora e Scanner

<sub>Pasta: `01_Impressora_e_Scanner/` · 8 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Limpar_Fila_e_Reiniciar_Spooler` | Resolve impressão travada, documento preso na fila e spooler parado. | ✅ |
| `02_Corrigir_Erros_Impressora_Compartilhada` | Corrige erros 0x0000011b, 0x00000709 e 0x00000bcb ao conectar em impressora de rede. | ✅ |
| `03_Listar_e_Remover_Impressoras` | Mostra as impressoras instaladas e remove a que você escolher (útil para reinstalar do zero). | ✅ |
| `04_Abrir_Gerenciador_de_Drivers` | Abre a janela do Windows para remover drivers de impressora antigos ou corrompidos. | ✅ |
| `05_Restaurar_Impressao_em_PDF` | A impressora Microsoft Print to PDF sumiu: reabilita o recurso do Windows e recria a impressora. | ✅ |
| `06_Fixar_Impressora_Padrao` | O Windows troca a impressora padrão sozinho: desliga o gerenciamento automático e fixa a escolhida. | — |
| `07_Reconectar_Fila_do_Servidor` | Fila compartilhada ficou órfã após a troca do servidor de impressão: conecta à nova fila (\\SERVIDOR\FILA). | — |
| `08_Scanner_WIA` | Multifuncional imprime mas o scanner não aparece nos aplicativos: reinicia o serviço WIA e lista os scanners. | ✅ |

### 02 · Rede

<sub>Pasta: `02_Rede/` · 7 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Resetar_Rede_Completo` | Winsock, TCP/IP, DNS, ARP e IP: o 'reset geral' para Wi-Fi sem internet e erros de DNS. | ✅ |
| `02_Limpar_DNS_e_Renovar_IP` | Reparo leve: limpa o cache de DNS, renova o IP e testa a conexão. Tente este antes do reset completo. | ✅ |
| `03_Trocar_DNS` | Troca o DNS por Google, Cloudflare ou Quad9 (ou volta ao automático). Ajuda quando sites não abrem ou a navegação está lenta. | ✅ |
| `04_Diagnostico_de_Rede` | Testa roteador, internet e DNS, e salva um relatório completo na Área de Trabalho. | ✅ |
| `05_Mostrar_Senhas_WiFi_Salvas` | Lista as redes Wi-Fi já salvas neste PC e suas senhas (para conectar outro aparelho). | ✅ |
| `06_Ativar_Compartilhamento_de_Rede` | Habilita o compartilhamento de arquivos/impressoras e a descoberta de rede (PCs que não se enxergam na rede local). | ✅ |
| `07_Reiniciar_Adaptadores_de_Rede` | Desliga e liga os adaptadores (Wi-Fi/Ethernet). A conexão cai por alguns segundos. | ✅ |

### 03 · Games

<sub>Pasta: `03_Games/` · 5 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Limpar_Cache_de_Shaders` | Limpa caches da NVIDIA, AMD, Intel e DirectX. Ajuda com travadas, texturas bugadas e jogos que crasham após atualizar o driver. | ✅ |
| `02_Plano_de_Energia_Desempenho` | Ativa o plano Alto Desempenho ou Desempenho Máximo (ou volta ao Equilibrado). | ✅ |
| `03_Modo_de_Jogo_e_Game_DVR` | Liga o Modo de Jogo do Windows e desliga a gravação em segundo plano (Game DVR), que pode causar queda de FPS. | ✅ |
| `04_Instalar_Runtimes_VC_DirectX_NET` | Instala os componentes que os jogos mais pedem (erros de DLL ausente, como MSVCP140.dll ou d3dx9). Usa o winget. | ✅ |
| `05_Limpar_Cache_dos_Launchers` | Limpa o cache da Steam, Epic Games, Ubisoft Connect e Battle.net (tela branca, loja que não carrega, downloads travados). | ✅ |

### 04 · Sistema

<sub>Pasta: `04_Sistema/` · 7 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `00_Criar_Ponto_de_Restauracao` | Cria um ponto de restauração. Recomendado ANTES de usar os outros scripts. | ✅ |
| `01_Reparar_Arquivos_SFC_DISM` | Verifica e repara arquivos corrompidos do Windows. Demora de 10 a 30 minutos. | ✅ |
| `02_Limpar_Arquivos_Temporarios` | Apaga temporários, cache de navegação do Windows e relatórios de erro. Opcionalmente esvazia a Lixeira. | ✅ |
| `03_Reparar_Windows_Update` | Reseta os componentes do Windows Update (atualização travada, erro ao baixar/instalar). | ✅ |
| `04_Reconstruir_Cache_de_Icones` | Corrige ícones em branco/errados e miniaturas que não aparecem. Reinicia o Explorer. | ✅ |
| `05_Verificar_Disco_CHKDSK` | Mostra a saúde dos discos, escaneia o C: ou agenda um reparo na próxima inicialização. | ✅ |
| `06_DotNet35_para_Sistema_Legado` | ERP ou programa antigo pede o .NET 3.5: habilita pelo Windows Update ou pela pasta sources\sxs da mídia do Windows. | ✅ |

### 05 · Audio e Bluetooth

<sub>Pasta: `05_Audio_e_Bluetooth/` · 2 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Reiniciar_Servicos_de_Audio` | Resolve 'sem som', dispositivo de áudio que não aparece e chiado após suspender o PC. | ✅ |
| `02_Reiniciar_Servicos_de_Bluetooth` | Resolve Bluetooth que não liga, não encontra aparelhos ou desconecta sozinho. | ✅ |

### 06 · Office

<sub>Pasta: `06_Office/` · 4 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Word_Modelo_Normal` | Word abre com erro ou documento novo sai com estilos quebrados: guarda o Normal.dotm e deixa o Word gerar um novo (com opção de restaurar). | — |
| `02_Excel_Arquivo_de_Inicializacao` | Excel abre uma pasta de trabalho indesejada ou trava ao iniciar: move arquivos da pasta XLSTART do usuário (e permite devolvê-los). | — |
| `03_Outlook_Painel_de_Navegacao` | Outlook clássico não consegue abrir a janela: executa Outlook /resetnavpane. | — |
| `04_Outlook_Modo_Seguro_Suplementos` | Outlook trava ao abrir depois de instalar um suplemento: abre em modo seguro para desativar suplementos. | — |

### 07 · Usuario e Apps

<sub>Pasta: `07_Usuario_e_Apps/` · 11 scripts</sub>

| Script | O que resolve | Admin |
|---|---|:-:|
| `01_Colar_na_Area_Remota` | Copiar e colar não funciona na sessão remota (RDP): reinicia o processo rdpclip. | — |
| `02_Janela_Fora_da_Tela` | Janela ficou fora da tela depois de tirar um monitor: traz a janela escolhida para o monitor principal. | — |
| `03_Miniaturas_no_Explorer` | Fotos aparecem só como ícone: reativa as miniaturas e avisa se uma política as bloqueia. | — |
| `04_OneDrive_Travado` | OneDrive fica processando alterações e não sincroniza: executa o reset do cliente (todas as contas do usuário). | — |
| `05_Loja_Nao_Abre` | A Microsoft Store não abre ou não baixa apps: executa o wsreset. | — |
| `06_Registrar_Fotos_ou_Calculadora` | Fotos ou Calculadora instalados mas não abrem para este usuário: registra o app novamente. | — |
| `07_Proxy_Manual_Esquecido` | Navegador acusa falha de proxy depois de sair de uma rede que usava proxy: mostra a configuração e desliga o proxy manual. | — |
| `08_Teclado_Ignora_Toques` | Teclado só aceita teclas seguradas ou ignora toques curtos: desliga as Teclas de Filtragem (e o atalho que as liga). | — |
| `09_Restaurar_Enviar_para_ZIP` | Sumiu a opção de pasta compactada em Enviar para: recria o destino e confere a associação da extensão. | — |
| `10_Visualizador_de_Fotos_Classico` | Traz de volta o Visualizador de Fotos do Windows 7 para escolher em Abrir com (por usuário, com opção de desfazer). | — |
| `11_Menu_de_Contexto_Classico` | Liga ou desliga o menu do botão direito completo, estilo Windows 10 (grava as duas chaves exigidas pelos builds recentes). | — |


**Admin ✅** = o script pede permissão de administrador sozinho. Os demais agem no perfil do usuário atual.

## Segurança e transparência

Todos os scripts são texto aberto: **leia antes de usar**. Em resumo:

- Nenhum script coleta dados, envia informações para a internet ou instala software escondido.
- As únicas operações que usam a rede são as nativas do Windows (Windows Update, `DISM`, `winget`), o teste de ping do diagnóstico de rede e, no script de runtimes dos games, o download oficial de pacotes da Microsoft via `winget`.
- A política de execução do PowerShell **não** é alterada; o `Bypass` vale só para o processo do script.
- Scripts que merecem atenção (todos mostram aviso na tela, e os mais críticos pedem confirmação):

| Script | Atenção |
|---|---|
| `01_.../02_Corrigir_Erros_Impressora_Compartilhada` | Reduz a segurança do spooler (regras que a Microsoft endureceu). Use só em rede de confiança. |
| `02_Rede/01_Resetar_Rede_Completo` | Reseta a pilha TCP/IP e **apaga IP fixo** configurado manualmente. Pede reinício. |
| `02_Rede/05_Mostrar_Senhas_WiFi_Salvas` | Mostra as senhas de Wi-Fi salvas **no próprio computador**. Exige administrador. |
| `02_Rede/06_Ativar_Compartilhamento_de_Rede` | Libera regras de firewall só para redes Privadas/Domínio, nunca públicas. |
| `03_Games/05_Limpar_Cache_dos_Launchers` | A opção Battle.net apaga a configuração do Agent e pede novo login. |
| `04_Sistema/03_Reparar_Windows_Update` | Renomeia `SoftwareDistribution` e `catroot2` (o Windows recria sozinho). |
| `07_.../04_OneDrive_Travado` | O reset vale para **todas** as contas do usuário. Nenhum arquivo é apagado. |

### ⚠️ Aviso

Este projeto é fornecido **"como está"**, sem garantias. Você é responsável por testar em uma máquina
virtual ou em um computador de teste antes de usar em produção e por manter backup dos seus dados.
Não é um produto da Microsoft e não tem qualquer afiliação com ela. *Windows*, *Office*, *OneDrive* e *Outlook* são marcas de seus respectivos donos.

## Estrutura do repositório

```text
.
├── INICIAR.bat                     # menu principal
├── 01_Impressora_e_Scanner/        # uma pasta numerada = uma categoria no menu
├── 02_Rede/
├── 03_Games/
├── 04_Sistema/
├── 05_Audio_e_Bluetooth/
├── 06_Office/
├── 07_Usuario_e_Apps/
├── assets/                         # imagens do repositório (ignorado pelo menu)
└── .github/                        # modelos de issue e PR (ignorado pelo menu)
```

Scripts em PowerShell vêm em pares: `Nome.bat` (launcher) + `Nome.ps1` (lógica).
O menu **só lista pastas cujo nome começa com número** e, dentro delas, os arquivos `.bat`.

## Adicionando seus próprios scripts

1. Crie uma pasta numerada ao lado do `INICIAR.bat`, por exemplo `08_Minhas_Ferramentas/`.
2. Coloque seus `.bat` dentro, com nome no formato `01_Nome_Do_Script.bat`.
3. Abra o menu. A categoria e os scripts aparecem sozinhos, e a tag `[ADMIN]` surge se o arquivo contiver `-Verb RunAs`.

Veja o [CONTRIBUTING](CONTRIBUTING.md) para as regras de codificação e estilo.

## Solução de problemas

| Sintoma | O que fazer |
|---|---|
| "O Windows protegeu o computador" (SmartScreen) | Clique em **Mais informações → Executar assim mesmo**. Ou, antes de extrair, clique com o botão direito no ZIP → **Propriedades → Desbloquear**. |
| O antivírus bloqueou um script | Scripts que mexem em registro, serviços e firewall podem gerar alerta falso. Leia o código e libere se confiar. |
| Logo com quadradinhos ou acentos errados | Use a fonte **Consolas** ou **Cascadia Mono**, ou abra pelo **Terminal do Windows**. Não afeta o funcionamento. |
| `.ps1` não executa em computador de empresa | Uma GPO pode impor a política de execução e anular o `Bypass`. Fale com o TI. |
| Quer pular a animação de abertura | Edite o `INICIAR.bat` e troque `INTRO=1` por `INTRO=0`. |

## Contribuindo

Contribuições são bem-vindas: novos scripts, correções, testes em versões diferentes do Windows.
Leia o [CONTRIBUTING](CONTRIBUTING.md), abra uma [issue](../../issues/new/choose) ou envie um Pull Request.
Encontrou uma falha de segurança? Veja a [política de segurança](SECURITY.md).

## Licença

Distribuído sob a licença **MIT**. Veja o arquivo [LICENSE](LICENSE).

---

<details>
<summary><b>🇬🇧 English summary</b></summary>

**SP Script · Windows Repair Toolkit** is a collection of 44 Batch and PowerShell scripts for
Windows 10/11 troubleshooting, run from an interactive terminal-style menu. Categories: printers & scanners,
network, games, system, audio & Bluetooth, Office, and per-user app fixes (OneDrive, Store, RDP clipboard, proxy...).
Plus Windows 11 extras: classic Photo Viewer and classic context menu.

**Usage:** download the ZIP from [Releases](../../releases/latest), extract it fully, run `INICIAR.bat`.
Scripts that need elevation ask for it themselves. Create a restore point first
(`04_Sistema\00_Criar_Ponto_de_Restauracao.bat`). Provided *as is*; test in a VM before using in production.
The UI language is Brazilian Portuguese.

</details>

# Política de segurança

## Versões com suporte

Apenas a versão mais recente publicada em [Releases](../../releases/latest) recebe correções.

## Como reportar uma vulnerabilidade

**Não abra uma issue pública** para falhas de segurança.

1. Abra a aba **Security** do repositório e clique em **Report a vulnerability** (relato privado).
2. Descreva o script afetado, o impacto e como reproduzir.

Você receberá uma resposta assim que possível. Depois da correção, o problema é divulgado no `CHANGELOG`.

## O que consideramos uma falha de segurança

- Script que execute algo diferente do que descreve, ou que envie dados para fora do computador.
- Elevação de privilégio indevida ou uso inseguro de caminhos, variáveis de ambiente e parâmetros.
- Alteração de configuração de segurança do Windows sem aviso e sem confirmação.

## Boas práticas para quem usa

- Baixe sempre pela página de [Releases](../../releases) deste repositório.
- Leia o código antes de executar. Todos os scripts são texto aberto.
- Teste em uma máquina virtual antes de usar em produção.

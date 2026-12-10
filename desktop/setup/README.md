# MLA Desktop Setup

Assistente experimental para Windows, compilado como MLA-Desktop-Setup.exe.

## O que esta versão faz

- Permite selecionar um arquivo ISO.
- Calcula o SHA-256 do arquivo.
- Faz uma verificação básica da assinatura ISO 9660.
- Abre a página de execuções e artefatos do GitHub.

## O que esta versão ainda não faz

- Não instala a MLA Desktop.
- Não cria pendrive inicializável.
- Não formata, apaga ou modifica discos e partições.
- Não altera a configuração de inicialização do Windows.

A ISO experimental atual é baseada no Ubuntu Desktop e ainda precisa de testes reais de inicialização e instalação. A verificação do arquivo não garante que a ISO seja inicializável.

## Compilação

O workflow .github/workflows/build-mla-setup.yml compila o executável em um servidor Windows do GitHub Actions. O resultado aparece no artefato MLA-Desktop-Setup-Windows.

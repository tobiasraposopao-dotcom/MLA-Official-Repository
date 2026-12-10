# MLA Desktop — Instalador e construção da ISO

Esta pasta reúne o começo do processo para construir a imagem instalável da MLA Desktop.

## Situação atual

**Protótipo de construção — ainda não gera uma ISO de lançamento.**

O repositório ainda precisa definir e implementar a seleção final de pacotes, ambiente gráfico, identidade visual, instalador, configuração de inicialização e testes de hardware. A referência Ubuntu 26.04 LTS / x86-64 registrada em outros documentos é provisória e deve ser confirmada antes de uma compilação oficial.

## Arquivos

- `build-iso.sh`: ponto de entrada experimental para preparar uma árvore de construção com GNU/Linux Live.
- `packages.list`: lista inicial, intencionalmente pequena, de pacotes a avaliar.

## Requisitos previstos

- Máquina de construção Ubuntu ou Debian compatível, x86-64.
- Acesso à internet e espaço livre em disco suficiente para baixar pacotes e montar a imagem.
- Ferramentas `live-build`, `debootstrap`, `squashfs-tools`, `xorriso` e `grub-pc-bin`/`grub-efi-amd64-bin`.
- Executar a compilação em máquina virtual ou ambiente descartável, não no computador principal.

## Uso experimental

Na pasta `desktop/installer`:

```bash
chmod +x build-iso.sh
./build-iso.sh
```

O script prepara a configuração inicial e chama o processo de construção. A compatibilidade de `live-build` com a versão-base escolhida precisa ser validada; se a ferramenta rejeitar a distribuição, não tente substituir o codinome por outro sem atualizar a documentação e testar a base.

## Antes de publicar uma ISO

1. Confirmar a versão-base e a arquitetura suportada.
2. Definir o ambiente gráfico, o instalador e os pacotes.
3. Incluir somente software que possa ser redistribuído legalmente.
4. Construir em ambiente limpo e reproduzível.
5. Testar inicialização UEFI e, se pretendido, BIOS legado em máquinas virtuais.
6. Testar instalação, rede, áudio, vídeo, armazenamento, suspensão e atualizações.
7. Gerar SHA-256, notas da versão e instruções de recuperação.

**Aviso:** nenhuma ISO oficial foi gerada ou validada por este commit. Não use uma imagem experimental para instalar em um computador com dados importantes.

# MLA Mobile — J8 Edition

A **J8 Edition** é a primeira edição planejada do MLA Mobile, com foco no Samsung Galaxy J8.

## Meta inicial

Investigar a viabilidade de desenvolver uma ROM personalizada baseada no Android 13 para uma variante compatível do Galaxy J8.

> Android 13 é uma meta de pesquisa, não uma compatibilidade confirmada. A disponibilidade de kernel, device tree, blobs proprietários, firmware e suporte de inicialização precisa ser verificada antes de definir uma versão.

## Identificação do aparelho

Antes de qualquer desenvolvimento ou instalação, confirmar:

- Código exato do modelo (por exemplo, SM-J810F ou outra variante).
- Região/operadora e revisão de hardware, quando aplicável.
- Processador e arquitetura da variante.
- Firmware atualmente instalado e versão do bootloader.
- Estado de desbloqueio do bootloader e métodos de recuperação disponíveis.

**Não use arquivos de outra variante.** Um pacote incorreto pode impedir a inicialização ou danificar o aparelho.

## Componentes a pesquisar

- Código-fonte do kernel e configuração correspondente.
- Device tree e vendor blobs compatíveis.
- Firmware e partições exigidas pela variante.
- Método seguro de desbloqueio e restauração.
- Compatibilidade de câmera, áudio, conectividade, sensores e carregamento.
- Processo de compilação reproduzível e verificação de integridade das imagens.

## Aplicativos previstos

- MLA Store
- MLA Settings
- MLA Camera
- Pixel Camera (ou implementação compatível inspirada na experiência Pixel)
- MLA Recovery

A inclusão de aplicativos Google ou serviços proprietários dependerá de compatibilidade, licenciamento e decisões futuras do projeto.

## Plano de trabalho

1. Confirmar a variante exata do Galaxy J8.
2. Levantar documentação, kernel, device tree e firmware disponíveis.
3. Avaliar a viabilidade real da base Android pretendida.
4. Preparar ambiente de compilação e configuração do dispositivo.
5. Compilar uma imagem experimental.
6. Testar inicialização e funções essenciais em aparelho de teste.
7. Publicar instruções e arquivos somente após validação.

## Aviso

Este diretório é documentação de planejamento. **Não há ROM instalável, pacote de firmware ou procedimento de instalação validado publicado aqui neste momento.** Não tente instalar arquivos experimentais ou de outros modelos no aparelho principal.

## Estado

**Planejamento e pesquisa — primeira edição MLA Mobile.**

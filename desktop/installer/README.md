# MLA Desktop — construção da ISO experimental

Esta pasta contém os arquivos e instruções para a construção experimental da MLA Desktop.

## Estado atual

**A primeira ISO experimental foi gerada pelo GitHub Actions.** O workflow baixou a imagem oficial Ubuntu 26.04.1 Desktop amd64, verificou seu SHA-256 e tentou remasterizá-la com o `livefs-editor`, adicionando o identificador `/etc/mla-release`.

O workflow terminou com sucesso e publicou o artefato `MLA-Desktop-ISO-experimental`. Isso confirma que o processo de geração e publicação do arquivo terminou, mas **não confirma que a ISO inicializa, instala ou funciona corretamente em hardware real**.

A imagem ainda é experimental: é uma Ubuntu Desktop remasterizada com identificação MLA, não uma distribuição totalmente personalizada. Tema, papel de parede, aplicativos próprios, instalador personalizado e testes de compatibilidade ainda precisam ser feitos.

## Arquivos

- `build-iso.sh`: rascunho anterior de construção com `live-build`; ainda não é o processo usado pelo workflow atual.
- `packages.list`: lista inicial de pacotes para avaliação futura.
- `mla-release`: identificação da edição experimental incluída na imagem.
- `../../.github/workflows/build-mla.yml`: workflow que gera e publica o artefato experimental.

## Construir pelo GitHub

O workflow pode ser executado pelo GitHub Actions. Ele baixa a imagem-base, verifica o checksum, executa a remasterização, verifica a existência da ISO e publica o artefato.

O arquivo fica disponível na página da execução, na seção **Artifacts**, como `MLA-Desktop-ISO-experimental`. O artefato é temporário e expira conforme a retenção configurada no workflow.

## Limitações e segurança

- Uma execução verde confirma que as etapas automatizadas terminaram sem erro; não substitui um teste de inicialização.
- A ISO ainda não foi validada em uma máquina virtual nem em computador físico.
- Não instale esta imagem em um computador com arquivos importantes.
- Antes de qualquer instalação futura, faça backup e confirme cuidadosamente o disco de destino.
- O computador de quem está desenvolvendo não precisa receber programas: a construção é feita no GitHub Actions.
 
## Teste visual automatizado

O workflow também tenta iniciar a ISO por até 120 segundos em uma máquina virtual QEMU no próprio servidor do GitHub Actions. Ele guarda uma captura da tela e o log do QEMU no artefato `MLA-Desktop-ISO-e-teste-visual`.

Esse teste é uma tentativa de observação, não uma aprovação automática: a etapa pode falhar ou não conseguir mostrar a tela dentro do tempo disponível. Mesmo quando a captura é criada, uma pessoa ainda precisa examiná-la para verificar se o menu ou a área de trabalho realmente apareceu. Isso não testa instalação em disco nem compatibilidade com hardware físico.

## Próximas etapas

1. Examinar a captura de tela e o log gerados pelo teste QEMU.
2. Corrigir eventuais problemas de inicialização.
3. Personalizar identidade visual e seleção de aplicativos.
4. Repetir a construção e os testes a cada versão.
5. Só considerar uma versão de lançamento depois de testes de instalação, hardware, atualizações e recuperação.

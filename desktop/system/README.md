# MLA Desktop — Sistema

Este diretório documenta a composição do sistema operacional MLA Desktop e o futuro processo de geração da ISO.

## Plataforma inicial

- Arquitetura: x86-64 (Intel/AMD 64 bits).
- Base de referência: Ubuntu 26.04 LTS (Resolute Raccoon).
- Ambiente gráfico: a definir após protótipo e testes de desempenho/acessibilidade.
- Gerenciador de pacotes: APT, herdado da base Ubuntu.
- Sessão gráfica e display server: validar a compatibilidade dos componentes escolhidos.

## Componentes a definir

- Identidade visual, tema, ícones e tela de inicialização MLA.
- Seleção de pacotes e serviços padrão.
- Configuração de atualizações e repositórios.
- Usuários, permissões e política de segurança.
- Instalador e experiência de primeira inicialização.
- Idiomas, acessibilidade, áudio, rede, impressão e Bluetooth.

## Processo de construção planejado

1. Criar uma configuração reproduzível da base.
2. Selecionar pacotes e remover apenas componentes cuja remoção seja segura.
3. Adicionar personalizações e aplicativos MLA.
4. Gerar uma imagem ISO de teste em ambiente de compilação adequado.
5. Verificar integridade e inicialização em máquina virtual.
6. Testar em hardware físico compatível.
7. Publicar versão, checksums, notas e limitações.

## Regras de segurança

- Não executar scripts de instalação sem revisão.
- Não incluir credenciais, tokens ou chaves privadas no repositório.
- Não publicar uma imagem como estável sem testes.
- Preservar avisos de licença e atribuição dos projetos-base.

## Estado

**Planejamento.** Nenhuma ISO foi gerada neste diretório ainda.

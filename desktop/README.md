# MLA Desktop

O **MLA Desktop** é a edição para computadores da família Minhas Lembranças Antigamente.

## Objetivo

Criar um sistema operacional para PCs e notebooks com identidade visual MLA, baseado em Ubuntu, arquitetura inicial **x86-64 (Intel/AMD 64 bits)** e preferência por software livre.

## Base de sistema

A base de referência inicial será **Ubuntu 26.04 LTS (Resolute Raccoon)**, sujeita à validação durante a construção da imagem. A escolha de uma versão LTS prioriza estabilidade e suporte prolongado. Consulte as [notas oficiais do Ubuntu](https://documentation.ubuntu.com/release-notes/26.04/) e a [página oficial de download](https://ubuntu.com/download/desktop).

A MLA Desktop não é uma ISO oficial do Ubuntu. Será uma distribuição derivada/customizada, e deverá respeitar as licenças e marcas dos componentes utilizados.

## Aplicativos e ferramentas planejados

- **MLA Store** — catálogo de aplicativos da família MLA.
- **MLA Settings** — central de configurações.
- **MLA Mobile Manager** — ferramenta para detectar e gerenciar procedimentos compatíveis em dispositivos móveis MLA.
- **iOS Barato Installer** — projeto separado para investigar instalação e compatibilidade de dispositivos Apple antigos.
- **Histórias Windows** — catálogo de vídeos de criadores aprovados, incorporados por meio do YouTube.
- **Among Us** — acesso ao jogo original e uma edição especial MLA planejada. Distribuição do jogo original depende de autorização/licença da Innersloth; sem autorização, a MLA Store deverá direcionar à fonte oficial.
- **Firefox** — navegador padrão planejado.
- **Chromium** — alternativa de navegador.
- **Wine/Bottles** — opções para tentar executar alguns programas Windows; compatibilidade não é garantida.

## Estrutura

- [system/](./system/README.md) — base, configuração e processo de construção.
- [apps/](./apps/README.md) — aplicativos da MLA Desktop.
- [tools/](./tools/README.md) — ferramentas de instalação, manutenção e integração.

## Princípios

- Transparência sobre componentes livres e proprietários.
- Atualizações de segurança e fontes oficiais.
- Nenhum software ou jogo de terceiros será redistribuído sem licença ou autorização.
- Não prometer compatibilidade universal com arquivos .exe.
- Imagens de instalação devem ser testadas antes de serem marcadas como estáveis.

## Estado do projeto

**Planejamento e estrutura inicial.** Ainda não existe uma ISO MLA Desktop compilada ou validada. Os documentos deste diretório descrevem o plano; não são instaladores.

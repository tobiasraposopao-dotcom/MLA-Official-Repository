# MLA Desktop — visualização remota experimental

## Objetivo

Permitir que uma pessoa autorizada veja, pelo navegador, a tela da máquina virtual QEMU usada nos testes do MLA Desktop.

## Estado

**Planejamento iniciado; transmissão ao vivo ainda não implementada nem testada.**

O workflow atual do GitHub Actions salva capturas de tela em intervalos. Isso não é transmissão ao vivo.

## Como deverá funcionar

1. O GitHub Actions inicia o QEMU com a ISO experimental.
2. Um servidor de visualização fica disponível somente durante o teste.
3. Uma ponte de rede autenticada permite a conexão do navegador.
4. Ao terminar o teste, o QEMU e a ponte são encerrados.

## Segurança obrigatória

- Nunca publicar VNC, noVNC ou outra porta de controle sem autenticação.
- Nunca colocar tokens, senhas ou chaves diretamente no código do repositório.
- Credenciais devem ser guardadas em GitHub Actions Secrets.
- A página de visualização deve exigir autenticação antes de mostrar a tela.
- Não transmitir áudio, arquivos pessoais ou outras informações do computador de quem desenvolve.
- Encerrar automaticamente a sessão ao final do workflow.
- Não habilitar comandos remotos, teclado ou mouse na primeira versão: somente assistir.

## O que falta antes de programar a transmissão

É necessário que o responsável pela conta configure um serviço de túnel seguro e forneça a credencial por meio de GitHub Actions Secrets. Uma opção a avaliar é um túnel autenticado com proteção de acesso. A escolha depende de uma conta de serviço e das configurações de autenticação disponíveis.

**Não usar um túnel público sem proteção.** Sem o serviço e a credencial, não há como criar um endereço de visualização ao vivo com segurança.

## Testes necessários

- Confirmar que a tela do QEMU aparece no navegador.
- Confirmar que uma pessoa sem autorização não consegue assistir.
- Confirmar que o endereço deixa de funcionar quando o workflow termina.
- Confirmar que nenhum segredo aparece nos logs ou artefatos.

## Limitações

O GitHub-hosted runner é temporário. A visualização só poderá funcionar enquanto a execução estiver ativa, dentro dos limites de duração do GitHub Actions. Isso não transforma o runner em um computador permanente.


## Protótipo preparado no GitHub Actions

Foi adicionado o workflow manual `.github/workflows/mla-live-view.yml`. Ele baixa a ISO de uma execução anterior, inicia QEMU com VNC preso a `127.0.0.1`, publica a página noVNC somente em `127.0.0.1:6080` e inicia o conector `cloudflared`.

O workflow **não cria sozinho** a conta Cloudflare, o domínio, a política de acesso nem o túnel. Ele só deve ser executado depois de toda a proteção abaixo estar pronta.

### Configuração necessária (com ajuda de um adulto responsável)

1. Na conta Cloudflare, criar um Cloudflare Tunnel gerenciado remotamente.
2. Antes de publicar a rota, criar uma aplicação Access do tipo Self-hosted para o endereço escolhido e uma política **Allow** que permita somente a identidade autorizada. Não criar política Bypass nem deixar a aplicação sem política.
3. Na rota pública do túnel, apontar o serviço para `http://localhost:6080` e ativar **Protect with Access**, informando o team name e o AUD da aplicação.
4. Copiar o token do túnel e cadastrá-lo no repositório GitHub em **Settings → Secrets and variables → Actions → New repository secret**, com o nome exato `CLOUDFLARED_TUNNEL_TOKEN`.
5. Nunca enviar o token no chat, em issues, em arquivos do repositório ou em logs. Se for exposto, revogar/rotacionar o token no painel Cloudflare.

A documentação oficial recomenda criar a aplicação Access antes da rota do túnel, pois uma rota sem Access pode ficar acessível a qualquer pessoa. Também orienta ativar Protect with Access para validar o token no conector.

### Como executar depois da configuração

1. Abrir **Actions → MLA Desktop - visualização ao vivo protegida**.
2. Selecionar **Run workflow**.
3. Informar o número da execução que publicou o artefato `MLA-Desktop-ISO-e-teste-visual`.
4. Abrir o endereço protegido configurado no Cloudflare; a página noVNC fica em `/vnc.html?autoconnect=true&resize=scale`.
5. A sessão termina automaticamente após até 30 minutos ou quando a execução for cancelada.

### Limites e validação

- O workflow é experimental e ainda não foi executado. A configuração Cloudflare e o segredo ainda não foram fornecidos.
- O túnel não deve ser iniciado antes de Access estar configurado e validado.
- A primeira versão é somente para assistir; não habilita controle remoto intencional.
- VNC e noVNC escutam somente no endereço local do runner; a publicação externa depende do túnel protegido.
- A tela poderá mostrar o menu de inicialização ou erros, e não necessariamente a área de trabalho. O resultado precisa ser observado.
- A máquina GitHub é temporária; o tempo máximo desta sessão foi definido em 45 minutos no workflow, com espera planejada de 30 minutos.

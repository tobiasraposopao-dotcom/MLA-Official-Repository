# MLA Desktop — visualização remota experimental

## Objetivo

Permitir que uma pessoa autorizada veja, pelo navegador, a tela da máquina virtual QEMU usada nos testes do MLA Desktop.

## Estado

**Protótipo atualizado para Quick Tunnel protegido por e-mail. Ainda não foi executado nem validado de ponta a ponta.**

O workflow do GitHub Actions inicia QEMU e noVNC localmente e, em seguida, tenta criar um endereço temporário Cloudflare `trycloudflare.com` protegido por autenticação de e-mail. Isso é transmissão interativa da tela durante a execução, não uma gravação.

## Segurança

- VNC e noVNC escutam somente em `127.0.0.1` no runner.
- O Quick Tunnel usa `--allowed-mail`, que exige um PIN enviado ao e-mail permitido.
- Nunca publicar VNC/noVNC sem autenticação.
- Nunca colocar tokens, senhas ou e-mails privados diretamente no código, issues ou logs.
- O e-mail permitido fica em GitHub Actions Secrets, com o nome `MLA_LIVE_VIEW_ALLOWED_EMAIL`.
- A sessão encerra quando o workflow termina ou é cancelado.
- A primeira versão é somente para assistir; não habilita controle remoto intencional.

## Preparação (com ajuda de um adulto responsável)

1. Abra o repositório GitHub e vá a **Settings → Secrets and variables → Actions**.
2. Clique em **New repository secret**.
3. Em **Name**, escreva exatamente `MLA_LIVE_VIEW_ALLOWED_EMAIL`.
4. Em **Secret**, coloque o e-mail do responsável que poderá assistir à tela.
5. Salve. Não envie o e-mail nem códigos PIN pelo chat.

Não é necessário configurar uma conta Cloudflare, domínio, Access Application ou token de túnel para este método. O recurso de Quick Tunnel protegido por e-mail requer uma versão recente do `cloudflared` (2026.9.2 ou posterior, conforme a documentação consultada).

## Como executar

1. Abra **Actions → MLA Desktop - visualização ao vivo protegida**.
2. Selecione **Run workflow**.
3. Informe o número da execução que publicou o artefato `MLA-Desktop-ISO-e-teste-visual`.
4. Inicie a execução.
5. Quando o passo do Quick Tunnel mostrar o endereço temporário `trycloudflare.com`, abra-o acrescentando `/vnc.html?autoconnect=true&resize=scale&view_only=true`.
6. Na página de autenticação, o responsável digita o e-mail autorizado e depois o PIN recebido. Nunca compartilhe o PIN.
7. O endereço muda em cada execução e deixa de funcionar quando o processo termina.

## Limitações e validação

- O workflow é experimental e ainda não foi executado após esta alteração.
- É necessário confirmar que o artefato de ISO escolhido existe e que a máquina virtual inicia.
- O runner hospedado pelo GitHub é temporário; o workflow permite até 30 minutos de visualização, dentro de um limite total de 45 minutos.
- Quick Tunnels são destinados a testes e desenvolvimento, não têm garantia de disponibilidade.
- A tela poderá mostrar o menu de inicialização ou erros, e não necessariamente a área de trabalho.
- A autenticação por e-mail protege o acesso, mas o endereço temporário deve continuar sendo compartilhado somente com o responsável autorizado.

## Documentação oficial

- [Cloudflare Quick Tunnels](https://developers.cloudflare.com/tunnel/get-started/quick-tunnels/)
- [Cloudflare: proteger Quick Tunnels com autenticação por e-mail](https://developers.cloudflare.com/changelog/post/2026-10-02-protected-quick-tunnels/)

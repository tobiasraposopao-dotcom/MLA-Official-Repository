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

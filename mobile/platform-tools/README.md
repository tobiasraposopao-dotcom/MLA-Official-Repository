# MLA Platform Tools (ADB e Fastboot)

Esta pasta contém um instalador portátil para obter as ferramentas oficiais **Android SDK Platform-Tools** diretamente do Google.

## O que será disponibilizado

Depois de executar o script, a pasta `bin/` terá os arquivos oficiais, incluindo:

- `adb.exe` — Android Debug Bridge.
- `fastboot.exe` — ferramenta Fastboot.
- Bibliotecas auxiliares distribuídas no pacote oficial.

## Windows — sem instalar programas

1. Abra o PowerShell nesta pasta do repositório.
2. Execute:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\download-platform-tools.ps1
   ```

3. Aguarde o download e a extração.
4. Os executáveis ficarão em `bin\`.

O script não precisa de administrador e não altera o PATH do Windows. Ele baixa o pacote oficial do Google, extrai os arquivos localmente e não instala um programa no computador.

## Observações

- É necessário ter internet durante o download.
- Os executáveis não são armazenados diretamente neste repositório; o script sempre busca o pacote oficial do Google.
- Para consultar a versão, abra o PowerShell na pasta `bin` e execute `./adb.exe version` ou `./fastboot.exe --version`.
- **Atenção ao J8:** o Samsung Galaxy J8 normalmente usa Download Mode para instalação de firmware. A presença do `fastboot.exe` não significa que o aparelho aceite comandos Fastboot.
- Use apenas com aparelhos seus ou com autorização do proprietário.

Fonte oficial: https://developer.android.com/tools/releases/platform-tools

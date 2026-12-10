#!/usr/bin/env bash
set -Eeuo pipefail

# MLA Desktop — experimental ISO build entry point.
# Run this only in a disposable Ubuntu/Debian x86-64 build environment.

SCRIPT_DIR="$(cd -- "$(dirname -- -- "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${BUILD_DIR:-"${SCRIPT_DIR}/work"}"
DISTRO_CODENAME="${DISTRO_CODENAME:-resolute}"
ARCHITECTURE="${ARCHITECTURE:-amd64}"

fail() {
  printf 'ERRO: %s\n' "$*" >&2
  exit 1
}

[[ "$(uname -m)" == "x86_64" ]] || fail "A construção inicial está limitada a hosts x86-64."
command -v lb >/dev/null 2>&1 || fail "live-build não encontrado. Instale-o no ambiente de construção."
command -v debootstrap >/dev/null 2>&1 || fail "debootstrap não encontrado."
command -v xorriso >/dev/null 2>&1 || fail "xorriso não encontrado."
command -v mksquashfs >/dev/null 2>&1 || fail "squashfs-tools não encontrado."

if [[ -e "${BUILD_DIR}" ]]; then
  fail "A pasta de trabalho já existe: ${BUILD_DIR}. Remova-a manualmente após conferir seu conteúdo ou escolha BUILD_DIR."
fi

mkdir -p "${BUILD_DIR}"
cp "${SCRIPT_DIR}/packages.list" "${BUILD_DIR}/packages.list"

cd "${BUILD_DIR}"

# Configuração inicial baseada em live-build. A compatibilidade do codinome
# Ubuntu com a versão instalada de live-build deve ser confirmada antes do uso.
lb config \
  --distribution "${DISTRO_CODENAME}" \
  --architectures "${ARCHITECTURE}" \
  --binary-images iso-hybrid \
  --archive-areas "main universe restricted multiverse" \
  --debian-installer false

mkdir -p config/package-lists
cp packages.list config/package-lists/mla-desktop.list.chroot

cat <<'NOTICE'
Configuração inicial preparada.
A próxima etapa é executar 'lb build' neste diretório de trabalho.
A geração pode falhar se a versão de live-build não suportar a base escolhida.
Mesmo que seja gerada, a imagem será experimental e ainda precisará de testes.
NOTICE

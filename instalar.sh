#!/usr/bin/env bash
# Descarga e instala el escritorio. Uso:
#   curl -fsSL https://raw.githubusercontent.com/hugotroll2021-source/mi-escritorio/main/instalar.sh | bash
# Todo va dentro de una función para que una descarga cortada no ejecute nada a medias.
set -euo pipefail
principal() {
  local base="${BASE:-https://github.com/hugotroll2021-source/mi-escritorio/releases/latest/download}"
  [ "$(id -u)" -ne 0 ] || { echo "Ejecútalo con tu usuario, sin sudo."; exit 1; }
  command -v pacman >/dev/null || { echo "Solo para CachyOS/Arch."; exit 1; }
  local cache="${XDG_CACHE_HOME:-$HOME/.cache}" dir
  mkdir -p "$cache"
  [ "$(df --output=avail -k "$cache" | tail -1)" -gt 6000000 ] || { echo "Hacen falta al menos 6 GB libres."; exit 1; }
  dir="$(mktemp -d "$cache/mi-escritorio.XXXXXX")"
  cd "$dir"
  echo "Descargando el escritorio (unos 370 MB)…"
  curl -fL --retry 3 --progress-bar -O "$base/mi-escritorio.tar.zst"
  curl -fsSL --retry 3 -O "$base/mi-escritorio.tar.zst.sha256"
  sha256sum -c mi-escritorio.tar.zst.sha256 || { echo "La descarga está dañada; vuelve a ejecutar el comando."; exit 1; }
  command -v zstd >/dev/null || sudo pacman -S --needed zstd
  tar --zstd -xf mi-escritorio.tar.zst
  # Con «curl | bash» la entrada es el propio script: las preguntas se leen del terminal
  if { : < /dev/tty; } 2>/dev/null; then bash mi-escritorio/instalar.sh < /dev/tty
  else bash mi-escritorio/instalar.sh; fi
  cp mi-escritorio/LEEME.md "$HOME/LEEME-escritorio.md"
  echo "Atajos y ayuda: ~/LEEME-escritorio.md (los archivos descargados en $dir ya se pueden borrar)"
}
principal "$@"

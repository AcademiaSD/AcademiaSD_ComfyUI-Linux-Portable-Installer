#!/usr/bin/env bash
# Downloads uv (inside _tools) and starts the installer with a Python that uv manages.
# Nothing is installed in the system.
TOOLS="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)" || exit 1
fail() { printf '    [ERROR] %s\n' "$1" >&2; exit 1; }

export UV_CACHE_DIR="$TOOLS/uv-cache" UV_PYTHON_INSTALL_DIR="$TOOLS/uv-python" UV_NO_CONFIG=1 UV_PYTHON_INSTALL_BIN=0
unset PYTHONHOME PYTHONPATH VIRTUAL_ENV CONDA_PREFIX

[ "$(uname -s)" = Linux ] || fail "Linux only / Solo para Linux"
case "$(uname -m)" in
    x86_64) arch=x86_64 ;;
    aarch64 | arm64) arch=aarch64 ;;
    *) fail "Unsupported CPU / CPU no compatible: $(uname -m)" ;;
esac

# folders on exFAT / NTFS drives may not support links or programs
probe="$TOOLS/.probe.$$"
if ! ln -s start.sh "$probe" 2>/dev/null; then
    fail "This drive does not support symbolic links (exFAT/FAT?). Use a Linux drive / Este disco no admite enlaces simbolicos (exFAT/FAT?). Usa un disco de Linux"
fi
rm -f "$probe"

download_uv() {
    local url="https://github.com/astral-sh/uv/releases/latest/download/uv-$arch-unknown-linux-gnu.tar.gz" tmp code=1
    command -v tar >/dev/null || fail "tar is missing / falta tar"
    command -v curl >/dev/null || command -v wget >/dev/null || fail "curl or wget is needed / hace falta curl o wget"
    echo "    uv: $url"
    tmp="$(mktemp -d "$TOOLS/uv_tmp.XXXXXX")" || fail "Cannot write in / No se puede escribir en $TOOLS"
    if command -v curl >/dev/null; then curl -fL --retry 3 --progress-bar -o "$tmp/uv.tar.gz" "$url"
    else wget -q --tries=3 -O "$tmp/uv.tar.gz" "$url"; fi &&
        tar -xzf "$tmp/uv.tar.gz" -C "$tmp" --strip-components=1 && "$tmp/uv" --version &&
        mkdir -p "$TOOLS/uv" && mv -f "$tmp/uv" "$TOOLS/uv/uv" && code=0
    rm -rf "$tmp"
    return $code
}

if ! "$TOOLS/uv/uv" --version >/dev/null 2>&1; then
    download_uv || fail "uv could not be installed / No se pudo instalar uv"
elif [ "$1" = update ]; then
    download_uv || echo "    [!] uv was not updated / uv no se actualizo"
fi

if [ "$1" = edit ]; then
    py="$TOOLS/../python_embeded/bin/python3"
    [ -x "$py" ] && [ -f "$TOOLS/../ComfyUI/main.py" ] || fail "Run 1_install.sh first / Ejecuta antes 1_install.sh"
    shift
    exec "$py" -s "$TOOLS/editor.py" "$@"
fi
script=installer.py
if [ "$1" = extra ]; then script=extra.py; shift; fi
exec "$TOOLS/uv/uv" run --no-project --managed-python --python 3.13 python -s "$TOOLS/$script" "$@"

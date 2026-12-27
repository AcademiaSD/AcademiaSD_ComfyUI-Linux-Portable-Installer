#!/usr/bin/env bash
# Installs a portable ComfyUI in this folder
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh install "$@"

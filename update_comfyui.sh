#!/usr/bin/env bash
# Updates ComfyUI
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh update "$@"

#!/usr/bin/env bash
# Converts or repairs an old ComfyUI installation
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh convert "$@"

#!/usr/bin/env bash
# Menu: custom nodes from a URL, ComfyUI MCP for AI agents
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh extra "$@"

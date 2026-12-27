#!/usr/bin/env bash
# Optional: SageAttention (NVIDIA RTX 20 or newer)
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh sage "$@"

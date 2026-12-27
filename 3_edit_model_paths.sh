#!/usr/bin/env bash
# Editor of extra_model_paths.yaml (opens in the browser)
# AcademiaSD - https://www.youtube.com/@Academia_SD
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec bash _tools/start.sh edit paths "$@"

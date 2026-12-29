#!/usr/bin/env bash
# Installs Sellbird in a Claude Code cloud session, and seeds the French
# local-shops config if there is none yet. Safe to re-run. Sends nothing.
set -euo pipefail
cd "$(dirname "$0")/.."

[ -x .venv/bin/python ] || python3 -m venv .venv
.venv/bin/pip install -q --disable-pip-version-check -e .

# A trained or hand-edited config is never overwritten.
[ -e sellbird.local.yaml ] || cp config/france-commerces.yaml sellbird.local.yaml
echo "Sellbird ready: $(pwd)/.venv/bin/sellbird"

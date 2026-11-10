#!/usr/bin/env bash
set -euo pipefail

HISTORIAL_ORIGEN="$HOME/.bash_history"
HISTORIAL_DESTINO="./historial_ubuntu.txt"

if [ ! -f "$HISTORIAL_ORIGEN" ]; then
    touch "$HISTORIAL_DESTINO"
else
    # Filtro Regex robusto para prevenir fugas de secretos
    grep -v -E "password|token|bws|SECRET|export|IDENTIFIER|key|auth|login|private" "$HISTORIAL_ORIGEN" > "$HISTORIAL_DESTINO"
fi

if [[ -n $(git status --porcelain) ]]; then
    git add .
    git commit -m "chore(telemetry): automated bash history sync [$(date -u +'%Y-%m-%dT%H:%M:%SZ')]"
    git push origin main
    echo "[+] Sync completed successfully."
else
    echo "[*] Zero-entropy state. No modifications detected."
fi

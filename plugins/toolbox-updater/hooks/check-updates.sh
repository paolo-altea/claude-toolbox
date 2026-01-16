#!/bin/bash
#
# check-updates.sh - Controlla aggiornamenti del marketplace claude-toolbox
#
# Comportamento:
# 1. Se aggiornamenti disponibili → blocca e mostra messaggio
# 2. Se l'utente ripete il comando → prosegue (ha scelto di non aggiornare)
# 3. Se tutto aggiornato → prosegue silenziosamente
# 4. Non chiede più nella stessa sessione dopo la prima notifica
#

set -e

# === CONFIGURAZIONE ===
MARKETPLACE_REPO="paolo-altea/claude-toolbox"
MARKETPLACE_NAME="claude-toolbox"

# Directory per i flag di sessione (usa PPID per identificare la sessione Claude)
SESSION_ID="${PPID:-$$}"
FLAG_DIR="/tmp/claude-toolbox-updater"
FLAG_CHECKED="${FLAG_DIR}/checked-${SESSION_ID}"
FLAG_NOTIFIED="${FLAG_DIR}/notified-${SESSION_ID}"
FLAG_SKIPPED="${FLAG_DIR}/skipped-${SESSION_ID}"

# Timeout per git operations (secondi)
GIT_TIMEOUT=5

# === FUNZIONI ===

cleanup_old_flags() {
    # Rimuove flag più vecchi di 24 ore
    if [[ -d "$FLAG_DIR" ]]; then
        find "$FLAG_DIR" -type f -mmin +1440 -delete 2>/dev/null || true
    fi
}

get_remote_commit() {
    timeout "${GIT_TIMEOUT}" git ls-remote "https://github.com/${MARKETPLACE_REPO}.git" HEAD 2>/dev/null | cut -f1
}

get_local_commit() {
    # Trova la root del marketplace risalendo dalla directory dello script
    local script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    local marketplace_root="$(cd "${script_dir}/../../.." && pwd)"

    if [[ -d "${marketplace_root}/.git" ]]; then
        git -C "${marketplace_root}" rev-parse HEAD 2>/dev/null
    else
        echo ""
    fi
}

show_update_message() {
    local local_short="${1:0:7}"
    local remote_short="${2:0:7}"

    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  AGGIORNAMENTO DISPONIBILE per ${MARKETPLACE_NAME}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "  Versione locale:  ${local_short}"
    echo "  Versione remota:  ${remote_short}"
    echo ""
    echo "  Per aggiornare:"
    echo "    /plugin marketplace update ${MARKETPLACE_NAME}"
    echo ""
    echo "  Per continuare senza aggiornare:"
    echo "    Ripeti il comando precedente"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
}

# === MAIN ===

# Crea directory flag se non esiste
mkdir -p "$FLAG_DIR"

# Cleanup vecchi flag
cleanup_old_flags

# Se già controllato e tutto ok in questa sessione, prosegui
if [[ -f "$FLAG_CHECKED" ]]; then
    exit 0
fi

# Se l'utente ha già scelto di skippare in questa sessione, prosegui
if [[ -f "$FLAG_SKIPPED" ]]; then
    exit 0
fi

# Se è stato notificato di recente (< 60 sec) e sta riprovando, significa che vuole continuare senza aggiornare
if [[ -f "$FLAG_NOTIFIED" ]]; then
    notified_time=$(stat -f %m "$FLAG_NOTIFIED" 2>/dev/null || stat -c %Y "$FLAG_NOTIFIED" 2>/dev/null || echo 0)
    current_time=$(date +%s)
    elapsed=$((current_time - notified_time))

    if [[ $elapsed -lt 60 ]]; then
        # L'utente sta riprovando dopo la notifica → vuole proseguire senza aggiornare
        touch "$FLAG_SKIPPED"
        exit 0
    fi
fi

# Ottieni commit locale e remoto
LOCAL_COMMIT=$(get_local_commit)
REMOTE_COMMIT=$(get_remote_commit)

# Se non riesco a ottenere i commit (offline, errori), prosegui silenziosamente
if [[ -z "$LOCAL_COMMIT" ]] || [[ -z "$REMOTE_COMMIT" ]]; then
    touch "$FLAG_CHECKED"
    exit 0
fi

# Confronta i commit
if [[ "$LOCAL_COMMIT" == "$REMOTE_COMMIT" ]]; then
    # Tutto aggiornato
    touch "$FLAG_CHECKED"
    exit 0
else
    # Aggiornamento disponibile - notifica e blocca
    touch "$FLAG_NOTIFIED"
    show_update_message "$LOCAL_COMMIT" "$REMOTE_COMMIT"
    exit 1
fi

#!/usr/bin/env bash

# ==============================================================================
# 🌌 JARVIS-COSMIC-BRAIN - SRE AUTOMATION DEPLOYMENT SCRIPT (v2026.11)
# Implements: ADR-006 (RAM Secrets Isolation), ADR-008 (BWS Local Dev Fallback)
# ==============================================================================

set -euo pipefail
IFS=$'\n\t'

# Configuración de Rutas y Permisos Críticos (Declaración de Variables del Sistema)
SECRETS_RAM_DIR="/run/jarvis-secrets"
ENV_RAM_FILE="${SECRETS_RAM_DIR}/.env.runtime"
TOKEN_RAM_FILE="${SECRETS_RAM_DIR}/.bws_token"

echo "=== [1/5] Inicializando Entorno Efímero en RAM (ADR-006) ==="
if [ "$EUID" -ne 0 ]; then
    echo "⚠️ Error: Se requieren privilegios de Root (sudo) para montar el sistema de archivos en RAM."
    exit 1
fi

# Crear directorio en RAM (tmpfs) si no existe para mitigar ataques de persistencia en disco
if ! mountpoint -q "$SECRETS_RAM_DIR"; then
    mkdir -p "$SECRETS_RAM_DIR"
    mount -t tmpfs -o size=16M,mode=700,noexec,nosuid,nodev tmpfs "$SECRETS_RAM_DIR"
    echo "✅ Sistema de archivos temporal montado de forma segura en RAM: ${SECRETS_RAM_DIR}"
else
    echo "ℹ️ El punto de montaje en RAM ya existe y está activo."
fi

echo "=== [2/5] Extrayendo Credenciales desde la Tubería Criptográfica (ADR-008) ==="

# Mecanismo de persistencia efímera en RAM para evadir restricciones de env_reset en sudo
if [ -f "$TOKEN_RAM_FILE" ]; then
    BWS_ACCESS_TOKEN=$(cat "$TOKEN_RAM_FILE")
    export BWS_ACCESS_TOKEN
    rm -f "$TOKEN_RAM_FILE" # Destrucción atómica instantánea post-lectura
    echo "🧹 Token efímero purgado de la RAM local."
fi

# Control de presencia del binario BWS e inyección dinámica
if ! command -v bws &> /dev/null; then
    echo "ℹ️  BWS CLI no detectado en el sistema operativo."
    LOCAL_MOCK_ENV="${SECRETS_RAM_DIR}/.env.mock"
    
    if [ -f "$LOCAL_MOCK_ENV" ]; then
        echo "🔐 [MODO DEV] Cargando secretos simulados desde el búnker seguro en RAM..."
        DB_USER=$(sudo grep 'POSTGRES_USER=' "$LOCAL_MOCK_ENV" | cut -d= -f2)
        DB_PASS=$(sudo grep 'POSTGRES_PASSWORD=' "$LOCAL_MOCK_ENV" | cut -d= -f2)
        N8N_KEY=$(sudo grep 'N8N_ENCRYPTION_KEY=' "$LOCAL_MOCK_ENV" | cut -d= -f2)
    else
        echo "🔄 Conmutando de forma asíncrona hacia el Búnker de Respaldo: Google Cloud Secret Manager..."
        if command -v gcloud &> /dev/null; then
            DB_USER=$(gcloud secrets versions access latest --secret="JARVIS_POSTGRES_USER" 2>/dev/null || echo "")
            DB_PASS=$(gcloud secrets versions access latest --secret="JARVIS_POSTGRES_PASSWORD" 2>/dev/null || echo "")
            N8N_KEY=$(gcloud secrets versions access latest --secret="JARVIS_N8N_ENCRYPTION_KEY" 2>/dev/null || echo "")
        else
            echo "❌ Error Catastrófico: Ni Bitwarden, ni el Mock en RAM, ni Google Cloud están accesibles."
            exit 1
        fi
    fi
else
    echo "🔐 [MODO PROD] Token de Bitwarden validado. Descargando secretos corporativos..."
    RAW_BWS_JSON=$(bws secret list 2>/dev/null || echo "")
    if [ -z "$RAW_BWS_JSON" ] || [ "$RAW_BWS_JSON" == "" ]; then
        echo "❌ Error: El token de BWS es inválido o no tiene acceso a ningún secreto."
        exit 1
    fi
    DB_USER=$(echo "$RAW_BWS_JSON" | jq -r '. | select(.key=="POSTGRES_USER") | .value')
    DB_PASS=$(echo "$RAW_BWS_JSON" | jq -r '. | select(.key=="POSTGRES_PASSWORD") | .value')
    N8N_KEY=$(echo "$RAW_BWS_JSON" | jq -r '. | select(.key=="N8N_ENCRYPTION_KEY") | .value')
    unset RAW_BWS_JSON
fi

# Validar que no se hayan bajado strings vacíos
if [ -z "${DB_USER:-}" ] || [ -z "${DB_PASS:-}" ] || [ -z "${N8N_KEY:-}" ]; then
    echo "❌ Error: Algunos secretos críticos fueron recuperados con valores nulos."
    exit 1
fi

# Escribir el entorno estrictamente en la RAM con permisos de lectura exclusivos para Root
touch "$ENV_RAM_FILE"
chmod 600 "$ENV_RAM_FILE"

cat << EOF > "$ENV_RAM_FILE"
POSTGRES_USER=${DB_USER}
POSTGRES_PASSWORD=${DB_PASS}
N8N_ENCRYPTION_KEY=${N8N_KEY}
EOF

echo "✅ Secretos consolidados de manera atómica en el entorno en RAM."

echo "=== [3/5] Orquestando la Infraestructura FinOps mediante Docker ==="
# Exportar las variables al contexto de ejecución de Docker sin tocar el disco persistente
export $(grep -v '^#' "$ENV_RAM_FILE" | xargs)

# Levantar los contenedores forzando la compatibilidad de cgroups v2 locales para los límites de RAM
docker compose --env-file "$ENV_RAM_FILE" up -d --build 

echo "=== [4/5] Sanitización y Remoción de Huellas del Vector /proc ==="
# Limpieza física inmediata de las variables de la sesión del proceso actual de la Shell
unset DB_USER DB_PASS N8N_KEY
echo "🧹 Variables de sesión e inyecciones en frío purgadas con éxito."

echo "=== [5/5] Auditoría de Estado Operativo ==="
docker compose ps

echo "🚀 [DESPLIEGUE FINALIZADO] Ecosistema Jarvis operativo bajo restricciones FinOps rígidas."


#!/bin/sh
set -e

DATA_ROOT="/data/termix"
UPLOADS_DIR="/data/uploads"
PUID="${PUID:-1000}"
PGID="${PGID:-1000}"

read_option() {
  node /app/ha-options.mjs "$1"
}

# Persist Termix data and uploads inside Home Assistant's /data directory (included in HA backups)
mkdir -p "${DATA_ROOT}/ssl" "${UPLOADS_DIR}"
chmod 755 /data "${DATA_ROOT}" "${UPLOADS_DIR}" 2>/dev/null || true

# Symlink /app/uploads -> /data/uploads (preserving any pre-existing files)
if [ -d /app/uploads ] && [ ! -L /app/uploads ]; then
  cp -a /app/uploads/. "${UPLOADS_DIR}/" 2>/dev/null || true
  rm -rf /app/uploads
fi
ln -sfn "${UPLOADS_DIR}" /app/uploads

# Match upstream ownership rules on our persistent directories before handing off to /entrypoint.sh
if [ "$(id -u)" = "0" ]; then
  if [ "${PUID}" = "0" ]; then
    OWNER="0:0"
  else
    OWNER="${PUID}:${PGID}"
  fi
  find "${DATA_ROOT}" -path "${DATA_ROOT}/plugin-data/*" -prune -o -exec chown -h "${OWNER}" {} + 2>/dev/null || true
  chown -R "${OWNER}" "${UPLOADS_DIR}" 2>/dev/null || true
fi

export DATA_DIR="${DATA_ROOT}"
export SSL_CERT_PATH="${DATA_ROOT}/ssl/termix.crt"
export SSL_KEY_PATH="${DATA_ROOT}/ssl/termix.key"
export PORT="${PORT:-8080}"
export PUID
export PGID

# Read Home Assistant Add-on options from /data/options.json
OPT_ENABLE_SSL="$(read_option enable_ssl | tr -d '[:space:]')"
if [ "${OPT_ENABLE_SSL}" = "true" ]; then
  export ENABLE_SSL="true"
else
  export ENABLE_SSL="false"
fi

OPT_SSL_DOMAIN="$(read_option ssl_domain | tr -d '[:space:]')"
if [ -n "${OPT_SSL_DOMAIN}" ]; then
  export SSL_DOMAIN="${OPT_SSL_DOMAIN}"
fi

OPT_BASE_PATH="$(read_option base_path | tr -d '[:space:]')"
if [ -n "${OPT_BASE_PATH}" ]; then
  export BASE_PATH="${OPT_BASE_PATH}"
fi

OPT_TZ="$(read_option tz | tr -d '[:space:]')"
if [ -n "${OPT_TZ}" ]; then
  export TZ="${OPT_TZ}"
fi

exec "$@"

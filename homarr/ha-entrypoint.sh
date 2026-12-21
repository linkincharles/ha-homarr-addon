#!/bin/sh
set -e

DATA_DIR="/data/appdata"
KEY_FILE="/data/secret_encryption_key"

read_option() {
  node /app/ha-options.mjs "$1"
}

# Persist Homarr data inside Home Assistant's /data directory (included in HA backups)
mkdir -p "${DATA_DIR}/db" "${DATA_DIR}/redis" "${DATA_DIR}/trusted-certificates"
mkdir -p /appdata

for sub in db redis trusted-certificates; do
  if [ -d "/appdata/${sub}" ] && [ ! -L "/appdata/${sub}" ]; then
    cp -a "/appdata/${sub}/." "${DATA_DIR}/${sub}/" 2>/dev/null || true
    rm -rf "/appdata/${sub}"
  fi
  ln -sfn "${DATA_DIR}/${sub}" "/appdata/${sub}"
done

export DB_URL="${DATA_DIR}/db/db.sqlite"
export LOCAL_CERTIFICATE_PATH="${DATA_DIR}/trusted-certificates"

# Resolve SECRET_ENCRYPTION_KEY (user option > persisted auto-generated key)
OPT_KEY="$(read_option secret_encryption_key | tr -d '[:space:]')"
if [ -n "${OPT_KEY}" ]; then
  if ! printf '%s' "${OPT_KEY}" | grep -Eq '^[0-9a-fA-F]{64}$'; then
    echo "ERROR: 'secret_encryption_key' must be a 64-character hexadecimal string (generate with: openssl rand -hex 32)." >&2
    echo "Leave 'secret_encryption_key' empty to let the add-on generate and persist one automatically." >&2
    exit 1
  fi
  export SECRET_ENCRYPTION_KEY="${OPT_KEY}"
elif [ -z "${SECRET_ENCRYPTION_KEY:-}" ]; then
  if [ ! -s "${KEY_FILE}" ]; then
    echo "Info: No secret_encryption_key configured. Generating and persisting a new key at ${KEY_FILE}..."
    openssl rand -hex 32 > "${KEY_FILE}"
    chmod 600 "${KEY_FILE}"
  else
    echo "Info: Using persisted SECRET_ENCRYPTION_KEY from ${KEY_FILE}."
  fi
  export SECRET_ENCRYPTION_KEY="$(tr -d '[:space:]' < "${KEY_FILE}")"
fi

# Optional Homarr settings from Home Assistant UI
OPT_LOG_LEVEL="$(read_option log_level | tr -d '[:space:]')"
if [ -n "${OPT_LOG_LEVEL}" ]; then
  export LOG_LEVEL="${OPT_LOG_LEVEL}"
fi

OPT_BASE_URL="$(read_option base_url | tr -d '[:space:]')"
if [ -n "${OPT_BASE_URL}" ]; then
  export BASE_URL="${OPT_BASE_URL}"
fi

OPT_DISABLE_IPV6="$(read_option disable_ipv6 | tr -d '[:space:]')"
if [ "${OPT_DISABLE_IPV6}" = "true" ]; then
  export HOMARR_DISABLE_IPV6="true"
fi

OPT_TZ="$(read_option tz | tr -d '[:space:]')"
if [ -n "${OPT_TZ}" ]; then
  export TZ="${OPT_TZ}"
fi

exec /app/entrypoint.sh "$@"

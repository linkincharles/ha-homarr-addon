#!/usr/bin/env bash
set -euo pipefail

CONFIG_FILE="/data/go2rtc.yaml"
OPTIONS_FILE="/data/options.json"

mkdir -p /data

read_opt() {
  local key="$1"
  if [ -f "${OPTIONS_FILE}" ]; then
    jq -r --arg k "${key}" 'if .[$k] == null then "" else (.[$k] | tostring) end' "${OPTIONS_FILE}" 2>/dev/null || true
  fi
}

if [ ! -f "${CONFIG_FILE}" ]; then
  cat > "${CONFIG_FILE}" <<'EOF'
# Configuração do go2rtc (salva em /data/go2rtc.yaml - incluída nos backups do HA)
# Você pode editar este arquivo pela aba "Config" na interface web do go2rtc!
#
# Exemplo para câmera Yoosee (abre apenas 1 conexão RTSP na câmera e libera várias conexões simultâneas):
# streams:
#   camera_yoosee:
#     - rtsp://admin:SENHA@192.168.1.100:554/onvif1
#     # Se o áudio da Yoosee não tocar no navegador, use também:
#     # - ffmpeg:rtsp://admin:SENHA@192.168.1.100:554/onvif1#video=copy#audio=aac
#
# Depois de salvar e reiniciar, conecte qualquer app/NVR em:
#   rtsp://IP_DO_HOME_ASSISTANT:8554/camera_yoosee

api:
  listen: ":1984"
  origin: "*"

rtsp:
  listen: ":8554"

webrtc:
  listen: ":8555"

streams: {}
EOF
fi

OPT_TZ="$(read_opt tz | tr -d '[:space:]')"
if [ -n "${OPT_TZ}" ]; then
  export TZ="${OPT_TZ}"
fi

ARGS=(-config "${CONFIG_FILE}")

OPT_LOG_LEVEL="$(read_opt log_level | tr -d '[:space:]')"
if [ -n "${OPT_LOG_LEVEL}" ]; then
  LOG_CFG="$(jq -cn --arg lvl "${OPT_LOG_LEVEL}" '{log: {level: $lvl}}')"
  ARGS+=(-config "${LOG_CFG}")
fi

OPT_RTSP_USER="$(read_opt rtsp_username)"
OPT_RTSP_PASS="$(read_opt rtsp_password)"
if [ -n "${OPT_RTSP_USER}" ] && [ -n "${OPT_RTSP_PASS}" ]; then
  RTSP_CFG="$(jq -cn --arg u "${OPT_RTSP_USER}" --arg p "${OPT_RTSP_PASS}" '{rtsp: {username: $u, password: $p}}')"
  ARGS+=(-config "${RTSP_CFG}")
fi

exec go2rtc "${ARGS[@]}" "$@"

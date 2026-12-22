# Changelog

## 1.11.0

- Lançamento inicial do add-on baseado no `ghcr.io/alexxit/go2rtc:1.11.0` (com FFmpeg embutido).
- Suporte a Ingress na barra lateral do Home Assistant e portas RTSP (`8554`), WebRTC (`8555`) e Web UI (`1984`).
- Persistência em `/data/go2rtc.yaml` (incluída nos backups do Home Assistant) com exemplo pronto para câmeras Yoosee.
- Imagens multi-arquitetura (`amd64` e `aarch64`) publicadas automaticamente no GHCR.
- Traduções de interface em Português (Brasil) e Inglês.

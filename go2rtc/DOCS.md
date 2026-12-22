# go2rtc Add-on para Home Assistant

Este add-on executa o [**go2rtc**](https://github.com/AlexxIT/go2rtc) — proxy e restreamer de vídeo **RTSP / WebRTC / MSE / HLS** com **FFmpeg** embutido.

Ele resolve o problema de câmeras que aceitam **apenas 1 conexão RTSP por vez** (como câmeras **Yoosee**): o go2rtc mantém uma única conexão com a câmera e redistribui o vídeo para **quantos clientes simultâneos** você quiser (Home Assistant, Frigate, VLC, celular, NVR, etc.).

## Como adicionar sua câmera Yoosee

1. Instale e inicie o add-on.
2. Clique em **Abrir interface web** (ou habilite **Mostrar na barra lateral**).
3. Na interface do go2rtc, vá na aba **Config** e adicione sua câmera em `streams`:
   ```yaml
   streams:
     camera_yoosee:
       - rtsp://admin:SUA_SENHA@IP_DA_CAMERA:554/onvif1
   ```
   *(Se o áudio da Yoosee não tocar no navegador, adicione uma segunda linha para transcodificar apenas o áudio:)*
   ```yaml
   streams:
     camera_yoosee:
       - rtsp://admin:SUA_SENHA@IP_DA_CAMERA:554/onvif1
       - ffmpeg:camera_yoosee#audio=aac
   ```
4. Clique em **Save & Restart**.
5. Pronto! Agora você pode conectar **vários dispositivos/apps ao mesmo tempo** usando o link RTSP do go2rtc:
   ```text
   rtsp://<IP_DO_HOME_ASSISTANT>:8554/camera_yoosee
   ```
   E também assistir ao vivo em baixa latência pela aba **Streams** (WebRTC/MSE).

## Portas padrão

- **`1984/tcp`**: Interface web e API HTTP (também acessível pela barra lateral do Home Assistant via Ingress).
- **`8554/tcp`**: Servidor RTSP (restream para múltiplos clientes).
- **`8555/tcp` e `8555/udp`**: WebRTC.

> O go2rtc embutido do Home Assistant Core usa as portas `11984`/`18554`/`18555`, então não há conflito com este add-on. Se você também usar Frigate com portas expostas, pode ajustar as portas na aba **Configuração → Rede**.

## Opções de configuração

### `log_level`
Nível de logs (`trace`, `debug`, `info`, `warn`, `error`). Padrão: `info`.

### `rtsp_username` e `rtsp_password` *(opcionais)*
Se ambos forem preenchidos, protege o servidor RTSP (`porta 8554`) com usuário e senha:
`rtsp://usuario:senha@<IP_DO_HOME_ASSISTANT>:8554/camera_yoosee`.

### `tz`
Fuso horário do container (ex.: `America/Sao_Paulo`).

## Backups e persistência

O arquivo `/data/go2rtc.yaml` fica armazenado dentro de `/data` e é incluído automaticamente nos backups do Home Assistant.

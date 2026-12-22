# Charles — Home Assistant Add-ons

Repositório de add-ons para **Home Assistant OS** e **Home Assistant Supervised** com imagens multi-arquitetura pré-compiladas no `ghcr.io` e atualização automática diária.

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Flinkincharles%2Fha-homarr-addon)

## Add-ons disponíveis

| Add-on | Descrição | Porta padrão | Projeto oficial |
| :--- | :--- | :---: | :--- |
| [**Homarr**](./homarr/DOCS.md) | Dashboard moderno e personalizável para seus serviços e aplicativos (v2) | `7575` | [`homarr-labs/homarr`](https://github.com/homarr-labs/homarr) |
| [**Termix**](./termix/DOCS.md) | Gerenciador de servidores SSH, terminal web, SFTP e túneis self-hosted | `8080` | [`termix-ssh/termix`](https://github.com/termix-ssh/termix) |
| [**go2rtc**](./go2rtc/DOCS.md) | Proxy e restreamer RTSP/WebRTC/HLS para câmeras IP (Yoosee, ONVIF, etc.) | `1984` / `8554` | [`AlexxIT/go2rtc`](https://github.com/AlexxIT/go2rtc) |

## Instalação no Home Assistant

1. Clique no botão **Add Repository** acima **ou** acesse manualmente:
   **Configurações → Add-ons → Loja de Add-ons → menu (⋮) → Repositórios**.
2. Adicione a URL deste repositório:
   ```text
   https://github.com/linkincharles/ha-homarr-addon
   ```
3. Atualize a loja, escolha o add-on desejado (**Homarr** ou **Termix**) e clique em **Instalar**.
4. Clique em **Iniciar** e depois em **Abrir interface web**.

## Recursos incluídos

- **Imagens pré-compiladas multi-arquitetura (`ghcr.io`)**: instalação rápida em `amd64` e `aarch64` sem precisar compilar localmente no Home Assistant.
- **Atualização automática diária**: workflows independentes no GitHub Actions verificam novas releases estáveis upstream, testam o container, publicam a nova imagem multi-arch no GHCR e atualizam o repositório automaticamente.
- **Persistência compatível com Backups do Home Assistant**: todos os dados e configurações ficam salvos em `/data`.

## Arquiteturas suportadas

- `amd64` (x86_64)
- `aarch64` (ARM64 / Raspberry Pi 4 & 5)

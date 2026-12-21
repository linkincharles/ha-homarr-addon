# Homarr — Home Assistant Add-on

Repositório de add-on para instalar o [**Homarr v2**](https://github.com/homarr-labs/homarr) diretamente no **Home Assistant OS** ou **Home Assistant Supervised**.

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Flinkincharles%2Fha-homarr-addon)

## Instalação no Home Assistant

1. Clique no botão **Add Repository** acima **ou** acesse manualmente:
   **Configurações → Add-ons → Loja de Add-ons → menu (⋮) → Repositórios**.
2. Adicione a URL deste repositório:
   ```text
   https://github.com/linkincharles/ha-homarr-addon
   ```
3. Atualize a loja, localize **Homarr** e clique em **Instalar**.
4. Clique em **Iniciar** e depois em **Abrir interface web** (porta padrão `7575`).

## Recursos incluídos

- **Imagens pré-compiladas multi-arquitetura (`ghcr.io`)**: instalação rápida em `amd64` e `aarch64` sem precisar compilar localmente no Home Assistant.
- **Atualização automática diária**: workflow no GitHub Actions verifica novas releases estáveis do [`homarr-labs/homarr`](https://github.com/homarr-labs/homarr), testa o container, publica a nova imagem multi-arch no GHCR e atualiza o repositório automaticamente.
- **Geração automática de `SECRET_ENCRYPTION_KEY`**: se não informada na configuração, o add-on gera e persiste a chave automaticamente em `/data/secret_encryption_key`.
- **Persistência compatível com Backups do Home Assistant**: banco SQLite, Redis e certificados ficam salvos em `/data/appdata`.
- **Integração opcional com Docker**: basta desativar o *Modo de proteção* na página do add-on se desejar monitorar/gerenciar containers do host.

## Arquiteturas suportadas

- `amd64` (x86_64)
- `aarch64` (ARM64 / Raspberry Pi 4 & 5)

# Homarr Add-on para Home Assistant

Este add-on executa o [**Homarr v2**](https://github.com/homarr-labs/homarr) diretamente no Home Assistant.

## Como usar

1. Instale e inicie o add-on.
2. Aguarde a inicialização (o primeiro boot executa as migrações do banco SQLite).
3. Clique em **Abrir interface web** ou acesse `http://<IP_DO_HOME_ASSISTANT>:7575`.
4. Conclua o assistente inicial do Homarr para criar o usuário administrador.

## Opções de configuração

### `log_level`
Nível de logs exibidos na aba **Log** do add-on (`debug`, `info`, `warn`, `error`). Padrão: `info`.

### `disable_ipv6`
Desabilita a escuta IPv6 no Nginx interno (`HOMARR_DISABLE_IPV6=true`). Útil em redes sem IPv6 se ocorrer erro de bind. Padrão: `false`.

### `tz`
Fuso horário do container (ex.: `America/Sao_Paulo`).

### `secret_encryption_key` *(opcional)*
Chave hexadecimal de 64 caracteres usada pelo Homarr para criptografar credenciais no banco de dados.
- **Se deixada em branco**, o add-on gera uma chave segura automaticamente na primeira execução e a salva em `/data/secret_encryption_key` (incluída nos backups do Home Assistant).
- Para definir manualmente, gere uma chave com `openssl rand -hex 32`.

### `base_url` *(opcional)*
URL pública do Homarr (ex.: `https://homarr.seudominio.com`), útil quando acessado via proxy reverso ou para autenticação OIDC/MCP.

## Integração com Docker (opcional)

O Homarr pode listar e controlar containers Docker do host. Para ativar isso:
1. Na aba **Informações** do add-on, desative o **Modo de proteção**.
2. Reinicie o add-on.

> Com o Modo de proteção **ativado** (padrão), o Homarr funciona normalmente, apenas sem acesso ao socket Docker do host.

## Backups e persistência

Todos os dados do Homarr (banco SQLite, cache Redis, certificados confiáveis e chave de criptografia automática) são armazenados dentro de `/data`, sendo automaticamente incluídos nos backups do Home Assistant.

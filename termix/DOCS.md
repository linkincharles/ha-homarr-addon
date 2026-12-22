# Termix Add-on para Home Assistant

Este add-on executa o [**Termix**](https://github.com/termix-ssh/termix) — plataforma self-hosted baseada em plugins para gerenciamento de servidores via **SSH**, **terminal web**, **SFTP**, **túneis** e **monitoramento**.

## Como usar

1. Instale e inicie o add-on.
2. Aguarde a inicialização (o primeiro boot prepara o banco SQLite criptografado e os plugins padrão).
3. Clique em **Abrir interface web** ou acesse `http://<IP_DO_HOME_ASSISTANT>:8080`.
4. Crie sua conta de administrador no primeiro acesso.

## Opções de configuração

### `enable_ssl`
Ativa HTTPS interno no Nginx do Termix (porta `8443`). Por padrão fica `false` (HTTP na porta `8080`, recomendado ao usar proxy reverso ou rede local). Se ativar, defina também a porta `8443` na seção **Rede** da aba de configuração.

### `ssl_domain` *(opcional)*
Domínio usado na geração do certificado autoassinado quando `enable_ssl` está ativado (padrão: `localhost`).

### `base_path` *(opcional)*
Prefixo de caminho caso você publique o Termix atrás de um proxy reverso em subcaminho (ex.: `/termix`). Deve começar com `/`.

### `tz`
Fuso horário do container (ex.: `America/Sao_Paulo`).

## Backups e persistência

Todos os dados do Termix (banco SQLite, chaves criptografadas, dados de plugins, certificados SSL e uploads) são armazenados em `/data/termix` e `/data/uploads`, sendo incluídos automaticamente nos backups do Home Assistant.

# osTicket Helpdesk (Docker)

Автор: Лялькин Геннадий

Self-hosted helpdesk для интернет-провайдера: osTicket + MariaDB + Nginx (TLS) + Mailpit.

## Установка

```bash
cp .env.example .env
chmod 600 .env
# отредактировать .env: пароли и DOMAIN

echo "127.0.0.1 osticket.helpdesk.local" | sudo tee -a /etc/hosts
docker compose up -d
```

## Доступ

- Приложение: `https://osticket.helpdesk.local/` (логин/пароль из `.env`)
- Почта (Mailpit): `http://127.0.0.1:8025/`

## Бэкап

```bash
./scripts/backup.sh
./scripts/restore.sh
```
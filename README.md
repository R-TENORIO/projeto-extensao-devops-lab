# Projeto de Extensão II — Infraestrutura de Backup e Monitoramento em Contêineres (Laboratório)

Estudo de caso em ambiente de laboratório desenvolvido para o **Projeto de Extensão II** do curso superior de tecnologia em **DevOps**, simulando o banco de dados de um pequeno comércio (ERP) com backup automatizado, hash SHA-256, teste de restauração e monitoramento com Uptime Kuma v2.

## Arquitetura e componentes

* **Sistema operacional:** Ubuntu 26.04.1 LTS em VM no VMware Workstation.
* **Orquestração:** Docker Compose (`docker/docker-compose.yml`) com rede `docker_rede_devops` e volumes `docker_erp_data` e `docker_kuma_data`.
* **ERP simulado:** MariaDB 10.11 (`erp_db_lab`) com esquema e dados fictícios (`seed/01-schema.sql`).
* **Monitoramento:** Uptime Kuma v2 (`uptime_kuma_lab`) com banco SQLite e porta restrita a `127.0.0.1:3001`.
* **Scripts:** `scripts/00-check-ambiente.sh`, `scripts/backup-erp.sh` e `scripts/restore-erp.sh`.
* **Melhoria contínua:** registro PDCA em `docs/pdca.md`.

## Pré-requisitos testados

* VMware Workstation com Ubuntu 26.04.1 LTS.
* `docker` (29.1.3), `docker compose` (2.40.3), `git`, `curl`, `openssl` e `cron`.

## Como replicar em laboratório

1. Clonar o repositório e validar o ambiente:
   `git clone https://github.com/R-tenorio/projeto-extensao-devops-lab.git && cd projeto-extensao-devops-lab && chmod +x scripts/*.sh && ./scripts/00-check-ambiente.sh`
2. Configurar o arquivo `.env` na raiz a partir de `.env.example` (não versionado pelo `.gitignore`).
3. Subir os contêineres:
   `docker compose --env-file .env -f docker/docker-compose.yml up -d`
4. Gerar backup e verificar integridade:
   `./scripts/backup-erp.sh && sha256sum -c backups/*.sha256`
5. Restaurar o banco a partir de um backup:
   `./scripts/restore-erp.sh backups/erp_lab_AAAA-MM-DD_HHMM.sql.gz`
6. Agendar backup diário às 02:00 no `cron`:
   `( crontab -l 2>/dev/null; echo "0 2 * * * $HOME/projeto-extensao-devops-lab/scripts/backup-erp.sh >> $HOME/projeto-extensao-devops-lab/logs/cron.log 2>&1" ) | crontab -`
7. Acessar `http://127.0.0.1:3001`, escolher **SQLite** e criar um monitor **TCP Port** para `erp-db:3306`.

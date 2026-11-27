# Infra do Orange Pi

Serviços compartilhados entre projetos, fora do repositório do TaskHive. Sem DNS: cada app entra por uma porta.

| Pasta | Container | Porta no host |
|---|---|---|
| `postgres/` | `shared-postgres` | `5433` para clientes na LAN. As apps usam `shared-postgres:5432` na rede `shared-db`. |
| `nginx/` | `shared-nginx` | `8080` para o TaskHive. A porta `80` fica com o CasaOS. |
| `observability/` | `shared-prometheus`, `shared-grafana` | Grafana na `3002`. Prometheus só na rede `shared-proxy`. |

Volumes que já existem, marcados `external` (não apagar): `task_hive_pg`, `task_hive_grafana`, `task_hive_prometheus`.

```bash
docker network create shared-db
docker network create shared-proxy
cd /root/infra/postgres && docker compose up -d
cd /root/infra/observability && docker compose up -d
cd /root/infra/nginx && docker compose up -d
```

`.env` e `observability/scrape.d/*.yml` ficam só no servidor. Não entram neste repositório.

Para outro projeto: criar o banco e o role no Postgres, colocar a app nas redes, acrescentar um arquivo em `nginx/conf.d/` com outro `listen`, e um fragmento em `observability/scrape.d/` se a app expuser `/metrics`.

# ZealCom (retired)

ZealCom was the team chat at `zcom.zealmarketing.net`: Mattermost Team Edition 11.11.1 with our own
web app and server builds (forks of `mattermost/webapp` and `mattermost/server`, branch `zealcom`).
It ran on 130.61.109.188 behind the shared edge Caddy and was **retired on 2026-12-15**. Chat data and
backups were deleted on purpose; only this code copy is kept.

## What is here

| File | Purpose |
| --- | --- |
| `Dockerfile` | Builds the image from the official linux-arm64 release, then swaps in our web app (`client-dist/`) and server binary (`server-bin/mattermost`). |
| `docker-compose.yml` | Postgres 16 + the app. Was fronted by the shared edge Caddy (`reverse_proxy zealcom-app-1:8065`). |
| `backup.sh` | Daily DB dump + files backup (cron, 14 days kept). |
| `.env.example` | The two settings the server's `.env` had (values removed). |

The build outputs are too large for git, so they are attached to the
[`v11.11.1-zc5` release](../../releases/tag/v11.11.1-zc5):

- `zealcom-client-dist-11.11.1-zc5.tgz` → unpack to `client-dist/`
- `zealcom-server-bin-linux-arm64-11.11.1-zc5.tgz` → unpack to `server-bin/`

The source of the two forks was not found on the server or on the deploy laptop.

## Bring it back

```bash
tar -xzf zealcom-client-dist-11.11.1-zc5.tgz
tar -xzf zealcom-server-bin-linux-arm64-11.11.1-zc5.tgz
cp .env.example .env   # fill in POSTGRES_PASSWORD and MM_SQLSETTINGS_DATASOURCE
docker compose up -d --build
```

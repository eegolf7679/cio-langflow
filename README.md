# cio-langflow

Langflow deployed on Railway for CIO Datahub experiments.

- Image: `langflowai/langflow:latest`
- Auto-deploys from `main` on push.
- Database: external Postgres (Railway plugin) via `LANGFLOW_DATABASE_URL`.
- Auth: superuser created from `LANGFLOW_SUPERUSER` / `LANGFLOW_SUPERUSER_PASSWORD`.

## Required Railway env vars

```
LANGFLOW_DATABASE_URL=${{Postgres.DATABASE_URL}}
LANGFLOW_SUPERUSER=admin@cio.local
LANGFLOW_SUPERUSER_PASSWORD=<set in Railway>
LANGFLOW_SECRET_KEY=<random 32+ char>
LANGFLOW_AUTO_LOGIN=false
LANGFLOW_NEW_USER_IS_ACTIVE=false
PORT=7860
```

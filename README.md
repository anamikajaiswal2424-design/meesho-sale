# CodeIgniter storefront

## Deploy on Vercel

This is a PHP/CodeIgniter app, not a static site. Vercel must build the root `Dockerfile` with the **Container** framework preset (currently Beta). For an existing Vercel project, select **Container** under Project Settings → Build and Deployment → Framework Preset, then redeploy.

Add these environment variables in the Vercel project settings:

- `DB_HOST`
- `DB_NAME`
- `DB_USER`
- `DB_PASSWORD`
- `APP_ENCRYPTION_KEY` — use a private random value; do not commit it
- `CI_ENV=production`

The database host must allow connections from Vercel. Configure this with the database provider and use its required TLS settings.

Vercel's writable filesystem is temporary. This deployment stores sessions, logs, cache, and uploaded images under `/tmp`; they can be lost when an instance restarts or scales. Use persistent session and object storage before relying on admin uploads or long-lived sessions in production.

# FASTORDER on the Hostinger VPS

This production-oriented Compose file keeps SQL Server off the public network, keeps the WhatsApp gateway private, and uses Caddy to obtain and renew HTTPS for `app.belcorp.tech`.

## Important before deployment

- This app's SQL Server login is created by `database/plantillaweb.sql` with a development password. Change that SQL login to match the private VPS `.env` before putting real traffic on the site. Do not use the development defaults in production.
- SQL Server Express is the free production edition and has capacity limits. Review Microsoft's current edition limits before real business use.
- The current BAK/BACPAC files contain private application data. Do not add them to GitHub. `.gitignore` excludes these files and `backups/`.
- Rotate any VPS account/root password that was pasted into a chat or shared anywhere.
- Back up the SQL volume separately before every upgrade. A weekly VPS snapshot alone is not an application-aware database backup.
- Configure Google's OAuth client to allow `https://app.belcorp.tech` as an authorized JavaScript origin before testing Google login.

## DNS

Create an `A` record in Hostinger DNS:

| Type | Name | Points to | TTL |
| --- | --- | --- | --- |
| A | `app` | `179.66.149.228` | Default |

Do not change the existing `www` record. Wait for DNS to resolve before starting Caddy; Caddy obtains HTTPS automatically when ports 80/443 are reachable.

## Prepare the VPS

Use the Hostinger web terminal as root:

```bash
apt update
apt install -y git
mkdir -p /opt/fastorder
cd /opt/fastorder
git clone https://github.com/alexgallegos13/Plantillaweb..git .
```

The Git remote currently resolves to this repository. Confirm that the commit contains the exact code you intend to deploy. The local working tree may contain changes not yet pushed.

Create a private `.env` file with fresh unique secrets (never paste them into chat):

```bash
cp .env.vps.example .env
nano .env
chmod 600 .env
```

Do not start the application until the SQL backup has been uploaded/restored, its application login is secured, and the Google OAuth origin is updated.

## Firewall

Allow inbound SSH (22), HTTP (80), and HTTPS (443) in Hostinger's VPS firewall and Ubuntu firewall. Do not allow inbound 1433, 8080, or 2785.

## Start

After the database is safely restored and credentials verified:

```bash
cd /opt/fastorder
docker compose -f docker-compose.vps.yml up -d --build
docker compose -f docker-compose.vps.yml ps
docker compose -f docker-compose.vps.yml logs --tail=100 caddy app db
```

Keep Render running until the VPS app has been confirmed. Do not delete the Render service or the original database backup during migration.

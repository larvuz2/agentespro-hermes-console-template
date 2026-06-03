# agentesPRO Hermes Console Template

Template repo for deploying a private **Hermes Desktop / Dashboard** console per client.

This repo is intentionally separate from the public landing page repo:

- Landing site: `larvuz2/ai-agents-landing`
- Config console template: `larvuz2/agentespro-hermes-console-template`

## Important

For the real Hermes app, the client subdomain must point to the VPS, not to Netlify.

Hermes Dashboard uses backend APIs and live browser connections. Netlify can host static pages, but it does **not** reliably proxy WebSockets / live dashboard traffic.

Correct pattern:

```txt
config.client-domain.com
  → DNS A record
  → client VPS public IP
  → Caddy HTTPS + Basic Auth
  → 127.0.0.1:9119
  → hermes dashboard --tui
```

If the subdomain is connected to Netlify, it will show a static site, not the live Hermes dashboard.

## First implementation: agentesPRO

- Domain: `config.agentespro.app`
- VPS port: `127.0.0.1:9119`
- Service: `agentespro-hermes-dashboard.service`
- Public landing repo remains separate: `larvuz2/ai-agents-landing`

DNS required:

```txt
Type: A
Host: config
Value: 187.77.198.159
TTL: Auto
```

## Duplicate for a new client

1. Create/clone a new repo from this template.
2. Pick a client slug, for example `acme`.
3. Configure Hermes on that client's VPS/profile.
4. Install the systemd service with a unique service name.
5. Add a Caddy block for `config.client-domain.com`.
6. Point the subdomain A record to the VPS IP.
7. Verify local, then public HTTPS.

## Files

- `systemd/hermes-dashboard.service.template` — managed dashboard service.
- `caddy/Caddyfile.template` — Caddy reverse proxy + Basic Auth.
- `scripts/install-dashboard-service.sh` — installs/enables the service.
- `scripts/verify-dashboard.sh` — local/domain verification helper.
- `clients/agentespro/DEPLOYMENT.md` — first implementation notes.

## Verification

```bash
systemctl is-active agentespro-hermes-dashboard.service
curl -I http://127.0.0.1:9119/
caddy validate --config /etc/caddy/Caddyfile
curl -I https://config.agentespro.app/
```

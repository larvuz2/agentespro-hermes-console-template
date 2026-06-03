# agentesPRO Config Console — first implementation

## Live target

```txt
https://config.agentespro.app/
```

## Required DNS

```txt
Type: A
Host: config
Value: 187.77.198.159
TTL: Auto
```

Do not connect `config.agentespro.app` to the public landing repo or to Netlify if the goal is to see the live Hermes dashboard.

## VPS service

```txt
Service: agentespro-hermes-dashboard.service
Port: 127.0.0.1:9119
Command: hermes dashboard --host 127.0.0.1 --port 9119 --no-open --tui --skip-build
```

## Caddy

```txt
config.agentespro.app
  → basic_auth
  → reverse_proxy 127.0.0.1:9119
```

## Verify

```bash
systemctl is-active agentespro-hermes-dashboard.service
curl -I http://127.0.0.1:9119/
curl -I https://config.agentespro.app/
```

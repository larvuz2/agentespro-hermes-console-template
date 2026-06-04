# DNS fix for config.agentespro.app

The VPS is already serving the live Hermes Web Dashboard at `127.0.0.1:9119` through Caddy.

Current public DNS is wrong: `config.agentespro.app` points to Netlify IPs.

Change DNS to:

```txt
Type: A
Name/Host: config
Value: 187.77.198.159
TTL: Auto / 300
```

Remove any `config` records pointing to:

```txt
18.208.88.157
98.84.224.111
*.netlify.app
```

Also remove `config.agentespro.app` from Netlify site custom domains if it is attached there.

After propagation, verify:

```bash
dig +short config.agentespro.app A
curl -I https://config.agentespro.app/
```

Expected:

```txt
config.agentespro.app -> 187.77.198.159
HTTPS responds from Caddy, protected by Basic Auth
```

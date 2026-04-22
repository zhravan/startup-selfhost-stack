## Google SSO (oauth2-proxy)

This stack uses `oauth2-proxy` as a simple Google login gate in front of each app.

### Google Cloud Console setup

Create OAuth credentials (Web application) and add **Authorized redirect URIs** for each hostname you will use:

- `https://plane.<domain>/oauth2/callback`
- `https://kuma.<domain>/oauth2/callback`
- `https://paste.<domain>/oauth2/callback`

### Access restrictions

Use one (or both):

- `allowed_email_domains`: allow only `@yourcompany.com`
- `allowed_emails`: allowlist specific accounts

### Notes

- If you want a more “enterprise IdP” experience (groups, apps, MFA policies), add **Authentik** later and switch Caddy to protect upstreams via Authentik (OIDC/forward-auth).


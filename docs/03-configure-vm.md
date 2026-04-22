## Configure VM (Ansible)

Ansible configures a fresh Ubuntu VM to a production baseline:

- system updates + basic hardening
- Docker + Compose plugin
- Caddy reverse proxy
- `oauth2-proxy` Google SSO gate (optional but recommended)
- app stacks deployment
- restic backups to S3 (encrypted) + systemd timers

### 1) Inventory

Edit:

- `ansible/inventory/prod/hosts.yml`
- `ansible/inventory/prod/group_vars/all.yml`

### 2) Run

```bash
cd ansible
ansible-galaxy collection install -r requirements.yml
ansible-playbook -i inventory/prod/hosts.yml site.yml
```

### 3) Validate

- `https://plane.<domain>`
- `https://kuma.<domain>`
- `https://paste.<domain>`

If SSO is enabled, you should be prompted to log in via Google.


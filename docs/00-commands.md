## Commands (copy/paste runbook)

### Provision AWS (prod)

```bash
cp infra/envs/prod/env.example.hcl infra/envs/prod/env.hcl
$EDITOR infra/envs/prod/env.hcl

cd infra/envs/prod
terragrunt run-all init
terragrunt run-all apply
```

### Configure Google OAuth (SSO)

Add redirect URIs (see `docs/05-sso-google.md`):

- `https://plane.<domain>/oauth2/callback`
- `https://kuma.<domain>/oauth2/callback`
- `https://paste.<domain>/oauth2/callback`

### Configure the VM (prod)

```bash
cp ansible/inventory/prod/group_vars/all.example.yml ansible/inventory/prod/group_vars/all.yml
$EDITOR ansible/inventory/prod/group_vars/all.yml

$EDITOR ansible/inventory/prod/hosts.yml

cd ansible
ansible-galaxy collection install -r requirements.yml
ansible-playbook -i inventory/prod/hosts.yml site.yml
```

### Common day-2 commands (on the VM)

#### Check services

```bash
sudo docker ps
sudo docker compose -f /opt/startup-selfhost-stack/uptime-kuma/docker-compose.yml ps
sudo docker compose -f /opt/startup-selfhost-stack/spacebin/docker-compose.yml ps
sudo docker compose -f /opt/startup-selfhost-stack/gateway/docker-compose.yml ps
```

#### View logs

```bash
sudo journalctl -u caddy --no-pager -n 200
sudo docker logs --tail 200 oauth2-proxy-oauth2-proxy-1
```

#### Run a backup now

```bash
sudo /usr/local/bin/stack-backup
sudo systemctl list-timers | grep startup-stack-backup
```


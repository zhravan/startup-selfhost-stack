# startup-selfhost-stack

Self-host a privacy-first internal tool stack on AWS with:

- **Terragrunt/Terraform**: provisioning (Lightsail VM, S3 backup bucket, Route53 DNS)
- **Ansible**: VM hardening + Docker + Caddy + Google SSO gateway + app deployment
- **Backups**: encrypted, automated, restorable (restic → S3)

## What this repository targets

Initial tools:

- Plane (`plane.so`) — project management (self-host)
- Uptime Kuma — monitoring
- Spacebin (`spaceb.in`) — pastebin

## High-level architecture

- **AWS Lightsail**: single Ubuntu VM (cost-effective, easy)
- **Caddy**: reverse proxy + TLS + auth gate
- **Google SSO**: `oauth2-proxy` in front of apps (Caddy `forward_auth`)
- **Docker Compose**: runs each tool as a stack under `/opt/startup-selfhost-stack`
- **S3**: backup target (encrypted client-side by restic; server-side by S3)

## Repo layout

- `infra/`: Terragrunt live config + reusable Terraform modules
- `ansible/`: playbooks/roles to configure the VM and deploy stacks
- `stacks/`: Docker Compose stacks and configs (copied to the server by Ansible)
- `docs/`: runbooks (provision, deploy, backup/restore, upgrades)

## Quickstart (recommended flow)

1. Provision AWS resources with Terragrunt (Lightsail, S3, DNS).
2. Configure the VM with Ansible (harden, install Docker/Tailscale/Caddy, deploy stacks).
3. Validate access (Google SSO), then validate backups + do a restore drill.

See:

- `docs/00-commands.md`
- `docs/01-prereqs.md`
- `docs/02-provision-aws.md`
- `docs/03-configure-vm.md`
- `docs/04-backups-and-restore.md`


## Backups and restore

Backups use **restic** with:

- **client-side encryption** (restic repository password)
- uploads to **S3** (bucket is also encrypted server-side)

### What gets backed up

- Docker volumes under `/opt/startup-selfhost-stack`
- Optional Postgres dumps (where stacks use Postgres)

### Backup schedule

- Daily backup via `systemd` timer
- Retention policy:
  - 7 daily
  - 4 weekly
  - 6 monthly

### Restore drill (high level)

1. Provision a fresh VM.
2. Run Ansible to install baseline.
3. Run restic restore to `/opt/startup-selfhost-stack`.
4. Bring stacks back up.

This repo provides scripts on the VM:

- `/usr/local/bin/stack-backup`
- `/usr/local/bin/stack-restore`


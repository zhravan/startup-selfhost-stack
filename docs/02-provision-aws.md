## Provision AWS (Terragrunt)

This repo uses **Terragrunt** to deploy:

- Lightsail instance + static IP
- Route53 A records for your subdomains
- S3 bucket for backups
- IAM user + least-privilege policy for backup uploads

### 1) Configure environment values

Copy the example and edit values:

```bash
cp infra/envs/prod/env.example.hcl infra/envs/prod/env.hcl
```

### 2) Deploy

From repo root:

```bash
cd infra/envs/prod
terragrunt run-all init
terragrunt run-all apply
```

### 3) Create an access key for backups

The IaC creates an IAM user (no keys by default). Create an access key manually in AWS console for the user output by Terraform, then store on the VM (Ansible will install it into `/etc/startup-selfhost-stack/restic.env`).

### 4) Collect outputs

You’ll need:

- VM public IP (Lightsail static IP)
- DNS names (once propagated)
- Backup bucket name


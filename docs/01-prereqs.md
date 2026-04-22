## Prerequisites

### Local tools

- **AWS CLI** authenticated (`aws sts get-caller-identity` works)
- **Terraform** (installed)
- **Terragrunt** (installed)
- **Ansible** (installed)

### AWS account requirements

- A hosted zone in **Route53** for your domain (recommended)
- Permissions to create:
  - Lightsail instance + static IP
  - S3 bucket
  - IAM user/policy (for backup writes to S3)

### Domain plan

Decide subdomains:

- `plane.<domain>`
- `kuma.<domain>`
- `paste.<domain>`

### VM size guidance

- **Plane** is heavy. For “company/enterprise” use, prefer **4GB+ RAM**.
- A single 2GB VM can run Kuma + Spacebin comfortably, but Plane may be tight.


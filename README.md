# Jenkins on OCI (Terraform + Ansible)

Self‑hosted Jenkins packaged with:
- OCI Compute plugin (ephemeral agents)
- OCI DevOps plugin (artifacts + deployment trigger)
- Terraform, Ansible, OCI CLI preinstalled
- Configuration as Code (JCasC)
- Example pipelines for Terraform, Ansible, and OCI DevOps

## Quickstart
1. Copy `.env.example` to `.env` and fill in your values.
2. `docker compose up -d`
3. Open `http://<host>:8080`

See **docs/SETUP.md** for full steps.

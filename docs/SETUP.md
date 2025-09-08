# Setup Guide

## Prereqs
- Docker + Docker Compose
- An OCI user/API key with permissions to create instances/VPC resources.
- OCIDs for tenancy, user, subnet, image, compartment, etc.

## Configure
1) Copy `.env.example` to `.env` and set values.
2) Review `jenkins/plugins.txt` and `jenkins/casc/jenkins.yaml`.
3) Optional: edit Terraform sample under `terraform/` and Ansible under `ansible/`.

## Bring up Jenkins
```bash
docker compose up -d
```

Jenkins will auto-install plugins and load JCasC. Sign in and verify:
- Manage Jenkins → Clouds → Oracle Cloud Infrastructure (templates present)
- Credentials include OCIDs and private key (injected from env)

## Pipelines
- **Terraform**: `pipelines/Jenkinsfile.terraform`
- **Ansible**: `pipelines/Jenkinsfile.ansible`
- **OCI DevOps**: `pipelines/Jenkinsfile.ocidevops`

Create multibranch or pipeline jobs pointing at this repo; choose a Jenkinsfile.

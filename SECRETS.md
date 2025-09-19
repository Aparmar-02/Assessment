Secrets Management (Demo)

This project does not store secrets in the repo. Use one of the following approaches in production:

1) HashiCorp Vault (recommended)
   - Store DB credentials in Vault.
   - Render secrets into the container at runtime using Vault Agent sidecar or inject via environment variables.

2) Cloud secrets manager (AWS Secrets Manager / Azure Key Vault / GCP Secret Manager)
   - Use IAM roles for service accounts to fetch secrets at startup.

3) Kubernetes secrets (for k8s deployments)
   - Use External Secrets Operator to sync secrets from Vault/Cloud KMS into Kubernetes secrets.

Example Docker Compose (development only):

```yaml
environment:
  - MONGO_URI=${MONGO_URI} # set via .env (development only), DO NOT commit real creds
```

Never commit `.env` with real credentials. Rotate secrets regularly and use least-privilege access.

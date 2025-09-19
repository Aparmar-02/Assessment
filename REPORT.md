Security Report - Secure Node + Mongo Demo

Overview

This mini-project demonstrates container and CI/CD hardening for a Node.js + MongoDB application. It focuses on build-time hygiene, CI security gates, secrets handling, and IaC scanning.

Risks Identified

- Image bloat and vulnerable packages: Large base images or unscanned packages can contain CVEs.
- Privilege escalation via root containers: Running as root inside containers increases blast radius.
- Hardcoded secrets: Embedding secrets in source or images exposes credentials.
- Misconfigured IaC: Over-permissive IAM roles or public accessible resources.
- Runtime threats: Suspicious syscalls or file access remain undetected without runtime protection.

Implementations

- Docker
  - Multi-stage build splits build-time deps from runtime files, reducing final image size.
  - Uses `node:18-alpine` for a small base; creates a dedicated non-root `appuser` and switches to it.
  - Adds `HEALTHCHECK` for container orchestration to detect unhealthy containers.

- CI/CD
  - GitHub Actions pipeline includes Semgrep (static analysis) and Trivy (container scanning).
  - Trivy is configured to fail the job on CRITICAL findings; only successful builds push images to the registry.

- Secrets
  - `.env.example` provided; instructions recommend using a secrets manager like Vault or AWS Secrets Manager.
  - The Dockerfile and code avoid embedding secrets.

- IaC
  - Terraform placeholder added and tfsec workflow included to scan Terraform configurations.

Recommendations for Production

1. Use a hardened minimal runtime image (Distroless) and enable image signing (cosign).
2. Integrate a secrets manager and inject secrets at runtime via environment or CSI drivers.
3. Add runtime monitoring: Falco for behavior detection; enforce Seccomp/AppArmor profiles and drop unnecessary capabilities.
4. Harden MongoDB: require TLS, IP allowlists, and strong authentication; do not expose directly to the internet.
5. Enforce dependency scanning in CI and set policies to block known-vulnerable dependencies.

Conclusion

This repository is a starting point showing practical steps to reduce attack surface across build, CI, and IaC. For production, follow the recommendations and integrate organizational security controls (SCA, SBOMs, runtime monitoring, policy enforcement).

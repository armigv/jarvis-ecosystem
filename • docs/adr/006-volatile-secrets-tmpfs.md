# ADR-006: Zero-Knowledge Ephemeral Secret Injection via Volatile `tmpfs` (`/run/`)

* **Status:** Accepted  
* **Date:** 2026-04  
* **Compliance:** NIST SP 800-53 (SC-28) | OWASP ASVS v4.0 (V2.10)  

## Context
The `JARVIS-COSMIC-BRAIN` ecosystem orchestrates multiple containerized services (Go edge daemon, Java Spring Boot 3.3, PostgreSQL 16, and n8n) under strict Data Sovereignty and Zero-Trust requirements. Storing credentials in persistent `.env` files or unencrypted Docker environment variables exposes secrets to disk forensics, accidental Git commits, and host-level compromise.

## Decision
We prohibit persistent secret storage on disk and enforce a **Zero-Knowledge volatile memory workflow**:
1. **Runtime Retrieval:** Deployment scripts (`deploy.sh` and GitHub Actions CI/CD) retrieve credentials dynamically via Bitwarden Secrets Manager (`bws`).
2. **Volatile `tmpfs` Bunker:** Secrets are written exclusively to `/run/jarvis-secrets/` (mounted in RAM via `tmpfs`) with strict `chmod 600` ownership permissions.
3. **Atomic Self-Destruction:** Immediately after injecting the variables into container memory, the script executes an atomic `rm -f` wipe. Any host reboot physically evaporates residual secret state from hardware.

## Trade-offs & Consequences
* **Pros:** Zero plaintext secret footprint on persistent storage; full protection against cold-disk extraction; automated auditability.
* **Cons:** Requires an active `BWS_ACCESS_TOKEN` in volatile memory during host cold starts or manual container restarts.

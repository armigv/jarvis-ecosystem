# GEMINI.md — Architectural Contract & AI-Augmented Engineering Rules

> **Scope:** Global invariants for `JARVIS-COSMIC-BRAIN` (Go 1.22, Java Spring Boot 3.3, PostgreSQL 16 + `pgvector`, Docker).  
> **Rule:** Every LLM session, agentic CLI run, or pull request MUST comply with these constraints prior to local integration.

---

## 1. Extreme FinOps & Memory Budgets (< 1.5 GB Global RAM)
All generated code and container configurations must respect hard `cgroups v2` memory limits:
* **Global Idle Target:** `~1.1 GB RAM` (Hard Cap: `1.5 GB` across all running containers).
* **Layer 1 (`file-watcher-go`):** `< 8 MB RAM`.
* **Layer 2 (`postgres` + `pgvector`):** `< 250 MB RAM` (using pruned 768d HNSW indexes; target query latency `< 800 ms`).
* **Layer 3 (`n8n`):** `< 440 MB RAM`.
* **Layer 4 (`backend-computacional` Spring Boot + Python):** `< 700 MB RAM`.

## 2. Concurrency & OOM Prevention Standards (Go & Java)
* **No Unbounded Goroutines:** Always use fixed-size worker pools and buffered channels to enforce deterministic backpressure.
* **Zero-Copy Streaming:** Stream binary payloads via **Apache Arrow** buffers instead of loading full datasets into heap memory.
* **Mandatory Verification:** Any concurrency change in Go must pass `go test -race ./...` and show zero monotonic RSS slope in Prometheus/cAdvisor before merge.

## 3. Zero-Trust Secret Governance (NIST SP 800-53 / OWASP ASVS)
* **Strict Prohibition:** Never generate, commit, or read plaintext `.env` files on persistent disk.
* **Ephemeral `tmpfs` Only:** Secrets must be fetched at runtime via Bitwarden Secrets Manager (`bws`), written to `/run/jarvis-secrets/` (`chmod 600`), and atomically deleted (`rm -f`) immediately after injection.

## 4. Token Economy & Cloud Pre-Flight Gates
* **Context Hygiene:** Load only module-specific ADRs and schemas to prevent context rot.
* **Isolated Validation:** Offload heavy parsing scripts, syntax checks, and edge-case simulations to `--code-execution` cloud sandboxes before modifying local source files.

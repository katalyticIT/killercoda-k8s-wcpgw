# What Could Possibly Have Gone Wrong? — Kubernetes Scenarios (`killercoda-k8s-wcpgw`)

Hands-on KillerCoda scenarios designed for **application operators, testers, and developers** to
practice diagnosing and fixing common Kubernetes failures in real-world workflows.

- **Repository:** `git@github.com:katalyticIT/killercoda-k8s-wcphgw.git`
- **[KillerCoda Collection:](https://killercoda.com/creator/scenarios/what-could-possibly-have-gone-wrong)** `https://killercoda.com/creator/scenarios/what-could-possibly-have-gone-wrong`

![failed-container-image](img/what-could-possibly-have-gone-wrong-2_800x447.jpeg)

## How Each Scenario Is Structured

Every scenario follows a two-step guided flow so learners can practice independently first and fall back to clickable commands when needed:

1. **Introduction & Background (`intro.md` + `setup.sh`):** Introduces the realistic incident, why it happens across development, testing, and operations, and provisions the broken workload in a dedicated namespace.
2. **Step 1 — Investigate & Try Yourself (`step1.md`):** Sets the current `kubectl` context to the scenario namespace, provides core inspection commands (`kubectl get pods`, `kubectl get pod <pod-name> -o yaml | less`, `kubectl describe`, logs/events/probes/resources), and asks the learner to diagnose and fix the issue without a blocking check.
3. **Step 2 — Guided Solution (`step2.md` + `verify.sh`):** Lets learners press **Check** immediately if they already solved the problem in Step 1, or click `{{exec}}` command blocks to walk through diagnosis, `vi` (`kubectl edit`) or `kubectl patch` fixes, and verification.

## Scenarios Overview

| # | Directory | Scenario Title | Namespace | Failure Mode & Fix |
|---|---|---|---|---|
| 01 | `01-err-image-pull/` | ErrImagePull & ImagePullBackOff | `wcpgw-imgpull` | Bad image tag (`nginx:1.999-nonexistent`); update to a valid tag (`nginx:1.27-alpine`). |
| 02 | `02-crash-loop-backoff/` | CrashLoopBackOff | `wcpgw-crashloop` | Container exits immediately (`exit 1`) on startup; fix `args` so the worker stays running. |
| 03 | `03-oom-killed/` | OOMKilled (Exit Code 137) | `wcpgw-oomkilled` | Memory limit (`32Mi`) too low for workload allocation; raise `resources.limits.memory`. |
| 04 | `04-pending-scheduling/` | Pending Pods & Scheduling | `wcpgw-pending` | Unsatisfiable `nodeSelector` (`accelerator: gpu-v100-nonexistent`); remove or adjust selector. |
| 05 | `05-create-container-config-error/` | CreateContainerConfigError | `wcpgw-configerr` | Missing `ConfigMap` (`billing-config`); create `billing-config` (`EUR`) or switch to `us-billing-config` (`USD`). |
| 06 | `06-failed-probes/` | Failed Liveness & Readiness Probes | `wcpgw-probes` | `readinessProbe` hits `/readyz` (`404`) instead of `/healthz` (`200`); fix probe path and check `Endpoints`. |
| 07 | `07-dns-service-discovery/` | DNS & Service Discovery | `wcpgw-dns` | `Service` selector (`app: inventory-api-v99`) mismatches Pods (`app: inventory-api`); fix selector and verify `Endpoints`. |
| 08 | `08-ingress-tls-errors/` | Ingress & TLS Errors | `wcpgw-ingress` | `Ingress` targets backend port `8080` instead of `80` (`502 Bad Gateway`); fix backend port and verify TLS/routing. |
| 09 | `09-permissions-securitycontext-rbac/` | SecurityContext & RBAC Permissions | `wcpgw-perms` | `readOnlyRootFilesystem: true` blocks writing `/var/log/audit-agent`; add `emptyDir` mount and inspect `kubectl auth can-i`. |
| 10 | `10-storage-mount-issues/` | Storage & Mount Issues | `wcpgw-storage` | `metrics-pvc` uses `storageClassName: fast-storage-nonexistent` instead of `standard`; update class so PVC binds and Pod runs. |

## Repository Structure

```text
.
├── README.md
├── 01-err-image-pull/
├── 02-crash-loop-backoff/
├── 03-oom-killed/
├── 04-pending-scheduling/
├── 05-create-container-config-error/
├── 06-failed-probes/
├── 07-dns-service-discovery/
├── 08-ingress-tls-errors/
├── 09-permissions-securitycontext-rbac/
└── 10-storage-mount-issues/
```

Each scenario directory contains `index.json`, `setup.sh`, `intro.md`, `step1.md`, `step2.md`, `verify.sh`, and `finish.md`.

## Dual Licensing

This repository uses a dual license so code and educational prose can be shared cleanly:

- **Code, scripts, manifests, and configuration files** (`*.sh`, `*.json`, YAML manifests, and verification scripts): licensed under the **Apache License, Version 2.0**.
- **Text, scenario narratives, instructions, and Markdown documentation** (`*.md`, including `README.md`, `intro.md`, `step1.md`, `step2.md`, and `finish.md`): licensed under **Creative Commons Attribution 4.0 International (CC BY 4.0)**.

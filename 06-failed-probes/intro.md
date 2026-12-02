# What Could Possibly Go Wrong? Failed `LivenessProbe` or `ReadinessProbe`

## The Situation

A `checkout-api` service and Deployment were rolled out to namespace `wcpgw-probes`. The Pods stay `Running`, but `READY` shows `0/1` and calls to the `checkout-api` Service fail or time out.

In real-world **development, testing, and operations**, probe failures cause distinct symptoms:
- **Failed `readinessProbe`:** The container keeps running, but Kubernetes marks it unready and removes its IP from `Service` endpoints—causing `503` or connection/routing failures even when the process is alive.
- **Failed `livenessProbe`:** Kubernetes restarts the container repeatedly (`CrashLoopBackOff` once backoff kicks in)—often triggered by a wrong probe path/port, a deadlocked process, or `initialDelaySeconds` shorter than app startup time.
- **Developers & Testers:** Mismatched health paths (`/healthz` vs. `/readyz`), wrong ports, or test environments where a dependency check fails during startup.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect the Pod status, YAML, and probe events, and try fixing the probe configuration on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to pinpoint the failing `readinessProbe`, fix the endpoint path, and verify traffic reaches ready Pods.

Click **Start** to begin investigating.
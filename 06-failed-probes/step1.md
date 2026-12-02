# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-probes` namespace as your current context namespace so you do not have to pass `-n wcpgw-probes` on every command, then investigate why `checkout-api` is not ready.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-probes` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-probes
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-probes`.

1. **List Pods and check `READY` and `STATUS`:**
   ```bash
   kubectl get pods
   ```

2. **Read the full Pod specification in YAML:**
   Inspect `livenessProbe`, `readinessProbe`, and container ports using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect probe failure events and Service endpoints:**
   Check `Events` for `Readiness probe failed` or `Liveness probe failed`, and see whether any Pod IPs are attached to the `checkout-api` `Service`.
   ```bash
   kubectl describe pod <pod-name>
   kubectl get endpoints checkout-api
   ```

## Your Task

1. Check which probe is failing on `checkout-api` (`livenessProbe` or `readinessProbe`) and inspect the requested path/port in the Pod spec.
2. Update the `checkout-api` Deployment so the `readinessProbe` succeeds (for example, pointing `readinessProbe.httpGet.path` to `/healthz`).
3. Confirm that all `checkout-api` Pods reach `Running` and `1/1` ready and appear in `kubectl get endpoints checkout-api`.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
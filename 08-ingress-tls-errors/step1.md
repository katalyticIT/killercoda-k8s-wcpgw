# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-ingress` namespace as your current context namespace so you do not have to pass `-n wcpgw-ingress` on every command, then investigate why `portal-ingress` fails.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-ingress` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-ingress
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-ingress`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods
   ```

2. **Read a Pod specification in YAML:**
   Inspect Pod labels, ports, and container startup details using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect the Ingress, Service, and TLS Secret:**
   Compare the backend `service.port.number` in `portal-ingress` against `kubectl get svc portal-web`, and verify `portal-tls` exists.
   ```bash
   kubectl describe ingress portal-ingress
   kubectl get svc,ep portal-web
   kubectl get secret portal-tls
   ```

## Your Task

1. Inspect `portal-ingress`, `portal-web` (`Service` and `Endpoints`), and the `portal-tls` `Secret`.
2. Update `portal-ingress` so its backend service port matches the port exposed by the `portal-web` `Service` (`80`).
3. Verify that requesting `https://portal.wcpgw.local` (with `Host: portal.wcpgw.local` and `-k`) returns `portal-ok`.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
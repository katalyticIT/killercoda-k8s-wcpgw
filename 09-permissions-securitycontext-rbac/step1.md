# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-perms` namespace as your current context namespace so you do not have to pass `-n wcpgw-perms` on every command, then investigate why `audit-agent` fails.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-perms` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-perms
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-perms`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods
   ```

2. **Read a Pod specification in YAML:**
   Inspect `securityContext`, `serviceAccountName`, `volumeMounts`, and `volumes` using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect container logs, events, and RBAC permissions:**
   Check previous container logs for filesystem/permission errors, and test what `audit-sa` is allowed to do via `kubectl auth can-i`.
   ```bash
   kubectl logs -l app=audit-agent -c agent --previous --tail=20
   kubectl describe pod -l app=audit-agent
   kubectl auth can-i list pods --as=system:serviceaccount:wcpgw-perms:audit-sa
   kubectl auth can-i create deployments --as=system:serviceaccount:wcpgw-perms:audit-sa
   ```

## Your Task

1. Check why `audit-agent` exits on startup and verify its `securityContext` and `ServiceAccount` RBAC permissions.
2. Update the `audit-agent` Deployment so `/var/log/audit-agent` is backed by a writable `emptyDir` volume (`volumes` + `volumeMounts`).
3. Confirm that all `audit-agent` Pods reach `Running` and `1/1` ready without crashing.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
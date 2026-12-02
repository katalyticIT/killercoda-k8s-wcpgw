# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-configerr` namespace as your current context namespace so you do not have to pass `-n wcpgw-configerr` on every command, then investigate why `billing-worker` fails container creation.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-configerr` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-configerr
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-configerr`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods
   ```

2. **Read the full Pod specification in YAML:**
   Inspect `envFrom`, `env`, and `volumes` in the Pod YAML using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect Pod events and existing ConfigMaps/Secrets:**
   Look at `Events` to see which `ConfigMap` or `Secret` could not be found, and check what config objects exist in the namespace.
   ```bash
   kubectl describe pod <pod-name>
   kubectl get configmap,secret
   ```

## Your Task

1. Find out which `ConfigMap` or `Secret` is missing or misreferenced by `billing-worker`.
2. Create the missing `ConfigMap` `billing-config` in `wcpgw-configerr` (for example with `BILLING_CURRENCY=EUR`) or update the Deployment so its referenced `ConfigMap` exists.
3. Verify that all `billing-worker` Pods transition to `Running` and `1/1` ready.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
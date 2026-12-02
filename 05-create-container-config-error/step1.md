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

3. **Inspect Pod events and look for existing ConfigMaps:**
   Look at `Events` to see which `ConfigMap` could not be found, and check what ConfigMaps already exist in the namespace (and inspect their keys/values):
   ```bash
   kubectl describe pod <pod-name>
   kubectl get configmap
   kubectl get configmap <configmap-name> -o yaml
   ```

## Your Task

1. Identify which `ConfigMap` `billing-worker` expects and check which ConfigMaps already exist in `wcpgw-configerr`.
2. Decide whether to create the missing `billing-config` (`BILLING_CURRENCY=EUR`) or point `billing-worker` to an existing ConfigMap in the namespace.
3. Verify that all `billing-worker` Pods transition to `Running` and `1/1` ready.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.

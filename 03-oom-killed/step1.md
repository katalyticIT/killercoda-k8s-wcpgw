# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-oomkilled` namespace as your current context namespace so you do not have to pass `-n wcpgw-oomkilled` on every command, then investigate why `report-processor` keeps getting killed.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-oomkilled` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-oomkilled
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-oomkilled`.

1. **List Pods and check restart counts/status:**
   ```bash
   kubectl get pods
   ```

2. **Inspect termination reason, exit code, and resource limits:**
   Check `Last State` (`Reason: OOMKilled`, `Exit Code: 137`) and `Limits` under `Containers`.
   ```bash
   kubectl describe pod -l app=report-processor
   ```

3. **Check recent container logs before termination:**
   ```bash
   kubectl logs -l app=report-processor -c processor --previous --tail=20
   ```

## Your Task

1. Confirm that the container is being terminated with `OOMKilled` and exit code `137`, and check its current `limits.memory`.
2. Update the `report-processor` Deployment so `limits.memory` is high enough for the workload to finish allocating memory and stay running (for example `128Mi`).
3. Verify that all `report-processor` Pods reach `Running` and `1/1` ready without `OOMKilled` restarts.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.

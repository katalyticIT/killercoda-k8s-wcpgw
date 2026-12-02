# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-storage` namespace as your current context namespace so you do not have to pass `-n wcpgw-storage` on every command, then investigate why `metrics-collector` cannot start.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-storage` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-storage
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-storage`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods
   ```

2. **Read a Pod specification in YAML:**
   Inspect `volumes`, `volumeMounts`, and `claimName` using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect PVCs, PVs, and events:**
   Check why `metrics-pvc` is not `Bound` and compare its `storageClassName` against available `PersistentVolume`s (`pv`).
   ```bash
   kubectl get pvc,pv
   kubectl describe pvc metrics-pvc
   kubectl describe pod -l app=metrics-collector
   ```

## Your Task

1. Check the status of `metrics-pvc` and inspect available `PersistentVolume`s (`kubectl get pv`).
2. Update `metrics-pvc` so its `storageClassName` matches the available volume (`standard`) and binds cleanly (`Bound`).
3. Verify that `metrics-pvc` is `Bound` and `metrics-collector` reaches `Running` and `1/1` ready.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
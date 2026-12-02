# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-crashloop` namespace as your current context namespace so you do not have to pass `-n wcpgw-crashloop` on every command, then investigate why `order-worker` keeps crashing.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-crashloop` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-crashloop
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-crashloop`.

1. **List Pods, status, and restart counts:**
   Watch `RESTARTS` and `STATUS` to see Pods cycling into `CrashLoopBackOff`.
   ```bash
   kubectl get pods
   ```

2. **Read logs from the previous terminated container:**
   When a container restarts, `--previous` shows output from the earlier crashed run rather than a brand-new empty container instance.
   ```bash
   kubectl logs <pod-name> -c worker --previous
   ```

3. **Inspect Pod state, exit codes, and events:**
   Check `Last State` (`Exit Code`, `Reason`) and `Events` to confirm whether the container exited on its own or was killed externally.
   ```bash
   kubectl describe pod <pod-name>
   ```

## Your Task

1. Check the previous container logs and Pod status for `order-worker` to find why it exits.
2. Update the `order-worker` Deployment so the `worker` container runs a healthy loop instead of exiting immediately (for example, printing a startup message and sleeping so the process stays alive).
3. Confirm that Pods stay `Running` and `1/1` ready without restarts increasing.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.

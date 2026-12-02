# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-pending` namespace as your current context namespace so you do not have to pass `-n wcpgw-pending` on every command, then investigate why `analytics-engine` Pod stay in `Pending`.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-pending` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-pending
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-pending`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods
   ```

2. **Read the full Pod specification in YAML:**
   Inspect the Pod fields (such as `nodeSelector`, `tolerations`, `resources`, and `volumes`) using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect scheduler events and node labels/capacity:**
   Check the `Events` section at the bottom of `kubectl describe` and compare against your cluster nodes.
   ```bash
   kubectl describe pod <pod-name>
   kubectl get nodes --show-labels
   ```

## Your Task

1. Inspect a `Pending` Pod's YAML and events to see why the scheduler cannot place it on a node.
2. Update the `analytics-engine` Deployment so its `nodeSelector` does not block scheduling (for example, remove `nodeSelector` or match an existing node label).
3. Verify that the `analytics-engine` Pod transitions from `Pending` to `Running` and `1/1` ready.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.

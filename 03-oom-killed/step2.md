# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status and Restarts

Check the `report-processor` Pods and restart counts:

`kubectl get pods`{{exec}}

## 2. Inspect `OOMKilled` Status and Memory Limits

Check `Last State`, `Exit Code`, and `Limits` on the Pods:

`kubectl describe pod -l app=report-processor | grep -E "Name:|Last State:|Reason:|Exit Code:|Limits:|Requests:" -A 6`{{exec}}

You should see `Reason: OOMKilled`, `Exit Code: 137`, and `memory: 32Mi` under `Limits`.

## 3. Increase the Memory Limit

If you are familiar with `vi`, open the live Deployment in your editor and change `limits.memory` from `32Mi` to `128Mi`:

`kubectl edit deployment report-processor`{{exec}}

Otherwise, patch `spec.template.spec.containers[0].resources.limits.memory` directly using `kubectl patch`:

`kubectl patch deployment report-processor --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/resources/limits/memory", "value": "128Mi"}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and verify the Pods stay `Running` and `1/1` ready:

`kubectl rollout status deployment/report-processor`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- `Exit Code 137` (`128 + 9`) means the process received `SIGKILL`—when paired with `Reason: OOMKilled`, the container exceeded its memory limit (`resources.limits.memory`) or node memory.
- Always pair limit adjustments with realistic memory profiling so a memory leak is not simply masked by a larger limit.

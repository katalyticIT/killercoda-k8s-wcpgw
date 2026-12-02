# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status

Confirm the `analytics-engine` Pods are stuck in `Pending`:

`kubectl get pods`{{exec}}

## 2. Inspect Scheduling Events and `nodeSelector`

Check the Pod's `nodeSelector` and `FailedScheduling` events:

`kubectl get pod -l app=analytics-engine -o yaml | grep -E "nodeSelector:|accelerator:" -A 2`{{exec}}

`kubectl describe pod -l app=analytics-engine | grep -E "Name:|Node:|Events:|FailedScheduling|node\(s\) didn't match" -A 8`{{exec}}

You should see `accelerator: gpu-v100-nonexistent` and a `FailedScheduling` event indicating no node matched the Pod's `nodeSelector`.

## 3. Fix the Scheduling Constraint

If you are familiar with `vi`, open the live Deployment in your editor and remove or update the `nodeSelector` under `spec.template.spec`:

`kubectl edit deployment analytics-engine`{{exec}}

Otherwise, remove `spec.template.spec.nodeSelector` directly using `kubectl patch`:

`kubectl patch deployment analytics-engine --type='json' -p='[{"op": "remove", "path": "/spec/template/spec/nodeSelector"}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and confirm all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/analytics-engine`{{exec}}

`kubectl get pods -o wide`{{exec}}

## Key Takeaway

- A `Pending` Pod has not yet been bound to a node by `kube-scheduler`—container logs do not exist yet because no container has started.
- Always inspect Pod YAML (`-o yaml`), `Events` (`FailedScheduling`), node capacity/labels, and any `PersistentVolumeClaim` status to pinpoint whether the blocker is resources, selectors/taints, or storage.
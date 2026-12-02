# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pods, PVC, and PV Status

Inspect the Pod status and see that `metrics-pvc` is `Pending` while `wcpgw-metrics-pv` is `Available` under `storageClassName: standard`:

`kubectl get pods`{{exec}}

`kubectl get pvc,pv`{{exec}}

## 2. Inspect PVC and Pod Events

Check `metrics-pvc` and Pod events for why the volume has not bound:

`kubectl describe pvc metrics-pvc`{{exec}}

`kubectl describe pod -l app=metrics-collector | grep -E "Name:|Node:|Events:|unbound|Volume" -A 8`{{exec}}

You should see `metrics-pvc` requesting `storageClassName: fast-storage-nonexistent`, while `wcpgw-metrics-pv` uses `storageClassName: standard`.

## 3. Fix `storageClassName` on `metrics-pvc`

If you are familiar with `vi`, open the live `PersistentVolumeClaim` in your editor and change `spec.storageClassName` from `fast-storage-nonexistent` to `standard`:

`kubectl edit pvc metrics-pvc`{{exec}}

Otherwise, patch `spec.storageClassName` directly using `kubectl patch`:

`kubectl patch pvc metrics-pvc --type='json' -p='[{"op": "replace", "path": "/spec/storageClassName", "value": "standard"}]'`{{exec}}

## 4. Verify PVC Binding and Pod Readiness

Confirm `metrics-pvc` is `Bound` and `metrics-collector` is `Running` and `1/1` ready:

`kubectl get pvc,pv`{{exec}}

`kubectl rollout status deployment/metrics-collector`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- When a Pod is `Pending` with `unbound immediate PersistentVolumeClaims`, inspect `kubectl get pvc,pv` and `kubectl describe pvc` first to check `storageClassName`, `accessModes`, capacity, and provisioner events.
- For stateful workloads and test databases, also check `kubectl get volumeattachment` and `fsGroup` permissions whenever `Multi-Attach` or `MountVolume.SetUp failed` errors appear.
# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status and Restarts

Confirm the `order-worker` Pods are restarting and entering `CrashLoopBackOff`:

`kubectl get pods`{{exec}}

## 2. Inspect Previous Container Logs and Exit Details

Read the logs from the previous crashed container instance and inspect `Last State` and `Events`:

`kubectl logs -l app=order-worker -c worker --previous --tail=20`{{exec}}

`kubectl describe pod -l app=order-worker | grep -E "Name:|State:|Last State:|Reason:|Exit Code:|Events:" -A 8`{{exec}}

You should see the error message about `WORKER_QUEUE_URL` and `Exit Code: 1` under `Last State`.

## 3. Fix the Deployment Command/Args

If you are familiar with `vi`, open the live Deployment in your editor and update `args` so the container logs a ready message and stays running (`while true; do echo "order-worker running"; sleep 30; done`):

`kubectl edit deployment order-worker`{{exec}}

Otherwise, patch `spec.template.spec.containers[0].args` directly using `kubectl patch`:

`kubectl patch deployment order-worker --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/args", "value": ["while true; do echo \"order-worker running\"; sleep 30; done"]}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and confirm the new Pods are `Running` and `1/1` ready without crashing:

`kubectl rollout status deployment/order-worker`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- `CrashLoopBackOff` is a **restart backoff state**, not the crash error itself—always check `kubectl logs --previous` and the container `Exit Code` first.
- A non-zero exit code such as `1` usually points to an application or startup script error, whereas `137` indicates `OOMKilled` (`SIGKILL` from memory limit).

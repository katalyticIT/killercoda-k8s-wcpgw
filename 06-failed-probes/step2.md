# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status and Service Endpoints

Confirm the Pods are `Running` but `0/1` ready, and check `Endpoints` for `checkout-api`:

`kubectl get pods`{{exec}}

`kubectl get endpoints checkout-api`{{exec}}

## 2. Inspect Probe Configuration and Failure Events

Check the configured probes and recent readiness probe failure events:

`kubectl describe pod -l app=checkout-api | grep -E "Name:|Readiness:|Liveness:|Events:|Readiness probe failed|Liveness probe failed" -A 8`{{exec}}

You should see that `readinessProbe` requests `/readyz` on port `8080` and fails with HTTP `404`, while `/healthz` responds with `200`.

## 3. Fix the `readinessProbe` Path

If you are familiar with `vi`, open the live Deployment in your editor and change `readinessProbe.httpGet.path` from `/readyz` to `/healthz`:

`kubectl edit deployment checkout-api`{{exec}}

Otherwise, patch `spec.template.spec.containers[0].readinessProbe.httpGet.path` directly using `kubectl patch`:

`kubectl patch deployment checkout-api --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/readinessProbe/httpGet/path", "value": "/healthz"}]'`{{exec}}

## 4. Rollout Status and Readiness Verification

Watch the rollout complete and verify Pods are `1/1` ready and present in `Endpoints`:

`kubectl rollout status deployment/checkout-api`{{exec}}

`kubectl get pods`{{exec}}

`kubectl get endpoints checkout-api`{{exec}}

## Key Takeaway

- A failing `readinessProbe` pulls a Pod out of `Service` load balancing without killing the container; a failing `livenessProbe` restarts the container.
- Keep `livenessProbe` checks focused on process health (or use a `startupProbe` for slow starts) so transient slowness does not trigger unnecessary restart loops.
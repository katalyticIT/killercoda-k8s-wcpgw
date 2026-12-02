# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status

Confirm the `billing-worker` Pods are in `CreateContainerConfigError`:

`kubectl get pods`{{exec}}

## 2. Inspect Events and Referenced ConfigMaps

Check the Pod events for the missing `ConfigMap` or `Secret` name and list existing `ConfigMap` resources:

`kubectl describe pod -l app=billing-worker | grep -E "Name:|Events:|Error:|ConfigMap" -A 8`{{exec}}

`kubectl get configmap,secret`{{exec}}

You should see `Error: configmap "billing-config" not found` and no `billing-config` object in the namespace.

## 3. Create the Missing `ConfigMap` or Update the Deployment

Create the missing `billing-config` `ConfigMap` with `BILLING_CURRENCY=EUR`:

`kubectl create configmap billing-config --from-literal=BILLING_CURRENCY=EUR`{{exec}}

If you prefer editing or patching the live Deployment instead (for example if a different `ConfigMap` name should be used), you can open it in `vi` with `kubectl edit`:

`kubectl edit deployment billing-worker`{{exec}}

Or patch `spec.template.spec.containers[0].envFrom[0].configMapRef.name` directly with `kubectl patch`:

`kubectl patch deployment billing-worker --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/envFrom/0/configMapRef/name", "value": "billing-config"}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and confirm all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/billing-worker`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- `CreateContainerConfigError` happens before the container runtime starts the process—typically because a referenced `ConfigMap`, `Secret`, or key is missing in the Pod's namespace.
- Always verify both the **resource name** and **namespace** when troubleshooting missing `ConfigMap` or `Secret` references.
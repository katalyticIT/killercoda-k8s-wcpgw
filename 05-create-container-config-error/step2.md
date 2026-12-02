# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status

Confirm the `billing-worker` Pods are in `CreateContainerConfigError`:

`kubectl get pods`{{exec}}

## 2. Inspect Events and Existing ConfigMaps

Check the Pod events for the missing `ConfigMap` name and list existing ConfigMaps and their contents:

`kubectl describe pod -l app=billing-worker | grep -E "Name:|Events:|Error:|ConfigMap" -A 8`{{exec}}

`kubectl get configmap -o yaml`{{exec}}

You should see that `billing-config` is missing, while `us-billing-config` already exists with `BILLING_CURRENCY=USD`.

## 3. Choose an Option: Create `billing-config` (`EUR`) or Use `us-billing-config` (`USD`)

**Option A — Create the missing `billing-config` ConfigMap with `BILLING_CURRENCY=EUR`:**

`kubectl create configmap billing-config --from-literal=BILLING_CURRENCY=EUR`{{exec}}

**Option B — Use the existing `us-billing-config` ConfigMap instead:**

If you are familiar with `vi`, open the live Deployment in your editor and change `configMapRef.name` from `billing-config` to `us-billing-config`:

`kubectl edit deployment billing-worker`{{exec}}

Or patch `spec.template.spec.containers[0].envFrom[0].configMapRef.name` directly with `kubectl patch`:

`kubectl patch deployment billing-worker --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/envFrom/0/configMapRef/name", "value": "us-billing-config"}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and confirm all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/billing-worker`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- `CreateContainerConfigError` happens before the container starts when a referenced `ConfigMap`, `Secret`, or key is missing in the Pod's namespace.
- Always check existing ConfigMaps in the namespace (`kubectl get configmap`)—sometimes the right configuration already exists under a different name or regional variant.

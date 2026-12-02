# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pods, Service, and Endpoints

Inspect the running Pods and see that `inventory-api` has no backing `Endpoints`:

`kubectl get pods --show-labels`{{exec}}

`kubectl get svc,ep`{{exec}}

## 2. Inspect Service Selector and Client Logs

Check the `inventory-api` Service selector (`app: inventory-api-v99`) and `caller-client` failure logs:

`kubectl describe svc inventory-api`{{exec}}

`kubectl logs -l app=caller-client --tail=10`{{exec}}

## 3. Fix the `inventory-api` Service Selector

If you are familiar with `vi`, open the live Service in your editor and change `selector.app` from `inventory-api-v99` to `inventory-api`:

`kubectl edit svc inventory-api`{{exec}}

Otherwise, patch `spec.selector.app` directly using `kubectl patch`:

`kubectl patch svc inventory-api --type='json' -p='[{"op": "replace", "path": "/spec/selector/app", "value": "inventory-api"}]'`{{exec}}

## 4. Verify Endpoints and Service Reachability

Confirm `Endpoints` are populated and `caller-client` receives `inventory-ok`:

`kubectl get endpoints inventory-api`{{exec}}

`kubectl logs -l app=caller-client --tail=10`{{exec}}

## Key Takeaway

- DNS resolving a Service name only gets you to the virtual `ClusterIP`—if `Endpoints` is empty (often due to a mismatched `selector` or `ReadinessProbe` failure), traffic has no healthy Pod backend to hit.
- Always check `kubectl get svc,ep` alongside DNS (`nslookup`) and `NetworkPolicy` rules when debugging Service connectivity.
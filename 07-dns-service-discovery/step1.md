# Step 1: Investigate & Try Yourself

Start by setting the `wcpgw-dns` namespace as your current context namespace so you do not have to pass `-n wcpgw-dns` on every command, then investigate why `caller-client` cannot reach `inventory-api`.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-dns` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-dns
   ```
   Verify with `kubectl config view --minify --output 'jsonpath={..namespace}'` that it prints `wcpgw-dns`.

1. **List Pods and check their status:**
   ```bash
   kubectl get pods --show-labels
   ```

2. **Read a Pod specification in YAML:**
   Inspect Pod labels, containers, and commands using `less` (press `q` to quit `less`):
   ```bash
   kubectl get pod <pod-name> -o yaml | less
   ```

3. **Inspect Services, Endpoints, and client logs:**
   Check whether the `inventory-api` `Service` selects any Pod IPs and check `caller-client` logs.
   ```bash
   kubectl get svc,ep
   kubectl describe svc inventory-api
   kubectl logs -l app=caller-client --tail=10
   ```

## Your Task

1. Compare the `inventory-api` Pod labels against the `inventory-api` `Service` `Selector` and `Endpoints`.
2. Update the `inventory-api` `Service` selector so it matches the `inventory-api` Pods (`app: inventory-api`).
3. Confirm `kubectl get endpoints inventory-api` lists the Pod IPs and `caller-client` logs `inventory-ok`.

When you are ready, move on to **Step 2: Guided Solution**—no check is required to proceed.
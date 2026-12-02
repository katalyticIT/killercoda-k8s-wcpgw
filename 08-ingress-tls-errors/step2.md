# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pods, Service, Endpoints, and TLS Secret

Inspect the running Pods, `portal-web` Service/Endpoints, and `portal-tls` Secret:

`kubectl get pods`{{exec}}

`kubectl get svc,ep portal-web`{{exec}}

`kubectl get secret portal-tls`{{exec}}

## 2. Inspect Ingress Rules and Test HTTPS Access

Check `portal-ingress` details and test a request to `portal.wcpgw.local`:

`kubectl describe ingress portal-ingress`{{exec}}

`curl -sk -H "Host: portal.wcpgw.local" https://127.0.0.1/ | head -n 5`{{exec}}

You should see that `portal-web` listens on port `80`, while `portal-ingress` routes to port `8080`, causing `502 Bad Gateway`.

## 3. Fix the Backend Service Port on `portal-ingress`

If you are familiar with `vi`, open the live Ingress in your editor and change `spec.rules[0].http.paths[0].backend.service.port.number` from `8080` to `80`:

`kubectl edit ingress portal-ingress`{{exec}}

Otherwise, patch `spec.rules[0].http.paths[0].backend.service.port.number` directly using `kubectl patch`:

`kubectl patch ingress portal-ingress --type='json' -p='[{"op": "replace", "path": "/spec/rules/0/http/paths/0/backend/service/port/number", "value": 80}]'`{{exec}}

## 4. Verify Ingress Routing and TLS Response

Confirm `portal-ingress` targets port `80` and `curl` returns `portal-ok`:

`kubectl get ingress portal-ingress -o yaml | grep -E "host:|secretName:|number:"`{{exec}}

`curl -sk -H "Host: portal.wcpgw.local" https://127.0.0.1/`{{exec}}

## Key Takeaway

- An `Ingress` backend `service.port.number` must match the `Service`'s `port` (not necessarily the Pod's `containerPort`)—a mismatch commonly produces `502 Bad Gateway` or connection errors at the ingress controller.
- Always check both **routing** (`Host`, `path`, `Service`, `port`, `Endpoints`) and **TLS** (`Secret` existence, `tls.crt`/`tls.key`, hostname match) when troubleshooting Ingress failures.
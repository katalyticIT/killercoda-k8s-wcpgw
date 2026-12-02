#!/bin/bash
set -euo pipefail

NS="wcpgw-dns"

kubectl rollout status deployment/inventory-api -n "$NS" --timeout=60s >/dev/null
kubectl rollout status deployment/caller-client -n "$NS" --timeout=60s >/dev/null

ENDPOINTS=$(kubectl get endpoints inventory-api -n "$NS" -o jsonpath='{.subsets[*].addresses[*].ip}' || true)
if [ -z "$ENDPOINTS" ]; then
  echo "Service inventory-api in namespace $NS still has no ready endpoints."
  exit 1
fi

CLIENT_POD=$(kubectl get pods -n "$NS" -l app=caller-client -o jsonpath='{.items[0].metadata.name}')
if ! kubectl exec "$CLIENT_POD" -n "$NS" -- wget -qO- -T 5 http://inventory-api | grep -q "inventory-ok"; then
  echo "caller-client could not reach http://inventory-api and receive 'inventory-ok'."
  exit 1
fi

exit 0
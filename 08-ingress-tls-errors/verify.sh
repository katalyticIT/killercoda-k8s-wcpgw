#!/bin/bash
set -euo pipefail

NS="wcpgw-ingress"

kubectl rollout status deployment/portal-web -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=portal-web -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)
if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for portal-web in $NS."
  exit 1
fi

SVC_PORT=$(kubectl get svc portal-web -n "$NS" -o jsonpath='{.spec.ports[0].port}')
ING_PORT=$(kubectl get ingress portal-ingress -n "$NS" -o jsonpath='{.spec.rules[0].http.paths[0].backend.service.port.number}')

if [ "$ING_PORT" != "$SVC_PORT" ]; then
  echo "Ingress backend port ($ING_PORT) does not match portal-web Service port ($SVC_PORT)."
  exit 1
fi

if kubectl get svc ingress-nginx-controller -n ingress-nginx >/dev/null 2>&1; then
  RESP=$(curl -sk -H "Host: portal.wcpgw.local" https://127.0.0.1/ || true)
  if ! echo "$RESP" | grep -q "portal-ok"; then
    echo "Expected 'portal-ok' from https://127.0.0.1 with Host: portal.wcpgw.local, got: $RESP"
    exit 1
  fi
fi

exit 0
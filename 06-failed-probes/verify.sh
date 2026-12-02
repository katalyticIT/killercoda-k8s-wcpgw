#!/bin/bash
set -euo pipefail

NS="wcpgw-probes"

kubectl rollout status deployment/checkout-api -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=checkout-api -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for checkout-api in $NS."
  exit 1
fi

READINESS_PATH=$(kubectl get deployment checkout-api -n "$NS" -o jsonpath='{.spec.template.spec.containers[0].readinessProbe.httpGet.path}')
if [ "$READINESS_PATH" = "/readyz" ]; then
  echo "Deployment checkout-api readinessProbe still points to /readyz."
  exit 1
fi

exit 0
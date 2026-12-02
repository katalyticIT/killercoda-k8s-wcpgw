#!/bin/bash
set -euo pipefail

NS="wcpgw-configerr"

kubectl rollout status deployment/billing-worker -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=billing-worker -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for billing-worker in $NS."
  exit 1
fi

REF_CM=$(kubectl get deployment billing-worker -n "$NS" -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}' || true)
if [ -n "$REF_CM" ]; then
  if ! kubectl get configmap "$REF_CM" -n "$NS" >/dev/null 2>&1; then
    echo "Referenced ConfigMap '$REF_CM' still does not exist in namespace '$NS'."
    exit 1
  fi
fi

exit 0
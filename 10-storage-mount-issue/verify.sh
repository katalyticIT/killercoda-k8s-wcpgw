#!/bin/bash
set -euo pipefail

NS="wcpgw-storage"

PVC_PHASE=$(kubectl get pvc metrics-pvc -n "$NS" -o jsonpath='{.status.phase}')
if [ "$PVC_PHASE" != "Bound" ]; then
  echo "Expected metrics-pvc in namespace $NS to be Bound, got:${PVC_PHASE:-unknown}"
  exit 1
fi

kubectl rollout status deployment/metrics-collector -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=metrics-collector -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)
if [ "$READY_PODS" -lt 1 ]; then
  echo "Expected at least 1 Running and Ready Pod for metrics-collector in $NS."
  exit 1
fi

exit 0
#!/bin/bash
set -euo pipefail

NS="wcpgw-pending"

kubectl rollout status deployment/analytics-engine -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=analytics-engine -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 1 ]; then
  echo "Expected at least 1 Running and Ready Pods for analytics-engine in $NS."
  exit 1
fi

SELECTOR_VAL=$(kubectl get deployment analytics-engine -n "$NS" -o jsonpath='{.spec.template.spec.nodeSelector.accelerator}' || true)
if [ "$SELECTOR_VAL" = "gpu-v100-nonexistent" ]; then
  echo "Deployment analytics-engine still has the unsatisfiable nodeSelector accelerator=gpu-v100-nonexistent."
  exit 1
fi

exit 0

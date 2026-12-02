#!/bin/bash
set -euo pipefail

NS="wcpgw-crashloop"

kubectl rollout status deployment/order-worker -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=order-worker -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for order-worker in $NS."
  exit 1
fi

ARGS_JSON=$(kubectl get deployment order-worker -n "$NS" -o jsonpath='{.spec.template.spec.containers[0].args}')
if [[ "$ARGS_JSON" == *"exit 1"* ]]; then
  echo "Deployment order-worker still contains 'exit 1' in container args."
  exit 1
fi

exit 0

#!/bin/bash
set -euo pipefail

NS="wcpgw-oomkilled"

kubectl rollout status deployment/report-processor -n "$NS" --timeout=90s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=report-processor -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for report-processor in $NS."
  exit 1
fi

LIMIT_MEM=$(kubectl get deployment report-processor -n "$NS" -o jsonpath='{.spec.template.spec.containers[0].resources.limits.memory}')
if [ "$LIMIT_MEM" = "32Mi" ] \vert{}\vert{} [ -z "$LIMIT_MEM" ]; then
  echo "Expected limits.memory on report-processor to be raised above 32Mi (current: ${LIMIT_MEM:-none})."
  exit 1
fi

exit 0

#!/bin/bash
set -euo pipefail

kubectl rollout status deployment/web-frontend -n wcpgw-imgpull --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n wcpgw-imgpull -l app=web-frontend -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)

if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for web-frontend in wcpgw-imgpull."
  exit 1
fi

BAD_IMAGE=$(kubectl get deployment web-frontend -n wcpgw-imgpull -o jsonpath='{.spec.template.spec.containers[0].image}')
if [[ "$BAD_IMAGE" == *"nonexistent"* ]]; then
  echo "Deployment web-frontend still references the broken image ($BAD_IMAGE)."
  exit 1
fi

exit 0

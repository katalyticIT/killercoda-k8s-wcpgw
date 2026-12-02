#!/bin/bash
set -euo pipefail

NS="wcpgw-perms"

kubectl rollout status deployment/audit-agent -n "$NS" --timeout=60s >/dev/null

READY_PODS=$(kubectl get pods -n "$NS" -l app=audit-agent -o jsonpath='{range .items[*]}{.status.phase}{":"}{range .status.containerStatuses[*]}{.ready}{end}{"\n"}{end}' | grep -c '^Running:true$' || true)
if [ "$READY_PODS" -lt 2 ]; then
  echo "Expected at least 2 Running and Ready Pods for audit-agent in $NS."
  exit 1
fi

MOUNT_PATH=$(kubectl get deployment audit-agent -n "$NS" -o jsonpath='{.spec.template.spec.containers[0].volumeMounts[?(@.mountPath=="/var/log/audit-agent")].mountPath}' || true)
if [ "$MOUNT_PATH" != "/var/log/audit-agent" ]; then
  echo "Expected a volumeMount at /var/log/audit-agent on deployment audit-agent in $NS."
  exit 1
fi

exit 0
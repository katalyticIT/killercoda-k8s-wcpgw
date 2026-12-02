#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-pending --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: analytics-engine
  namespace: wcpgw-pending
  labels:
    app: analytics-engine
spec:
  replicas: 1
  selector:
    matchLabels:
      app: analytics-engine
  template:
    metadata:
      labels:
        app: analytics-engine
    spec:
      nodeSelector:
        accelerator: gpu-v100-nonexistent
      containers:
        - name: engine
          image: busybox:1.36
          command: ["/bin/sh", "-c"]
          args:
            - "while true; do echo 'analytics-engine running'; sleep 10; done"
EOF

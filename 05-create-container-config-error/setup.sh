#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-configerr --dry-run=client -o yaml | kubectl apply -f -

kubectl create configmap us-billing-config \
  --namespace=wcpgw-configerr \
  --from-literal=BILLING_CURRENCY=USD \
  --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: billing-worker
  namespace: wcpgw-configerr
  labels:
    app: billing-worker
spec:
  replicas: 2
  selector:
    matchLabels:
      app: billing-worker
  template:
    metadata:
      labels:
        app: billing-worker
    spec:
      containers:
        - name: worker
          image: busybox:1.36
          command: ["/bin/sh", "-c"]
          args:
            - "echo \"BILLING_CURRENCY=$BILLING_CURRENCY\"; while true; do sleep 30; done"
          envFrom:
            - configMapRef:
                name: billing-config
EOF

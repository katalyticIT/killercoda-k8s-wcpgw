#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-crashloop --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: order-worker
  namespace: wcpgw-crashloop
  labels:
    app: order-worker
spec:
  replicas: 2
  selector:
    matchLabels:
      app: order-worker
  template:
    metadata:
      labels:
        app: order-worker
    spec:
      containers:
        - name: worker
          image: busybox:1.36
          command: ["/bin/sh", "-c"]
          args:
            - "echo 'ERROR: missing required WORKER_QUEUE_URL configuration; exiting'; exit 1"
EOF

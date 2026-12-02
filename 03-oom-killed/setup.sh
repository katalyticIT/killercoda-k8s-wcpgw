#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-oomkilled --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: report-processor
  namespace: wcpgw-oomkilled
  labels:
    app: report-processor
spec:
  replicas: 2
  selector:
    matchLabels:
      app: report-processor
  template:
    metadata:
      labels:
        app: report-processor
    spec:
      containers:
        - name: processor
          image: python:3.11-alpine
          command: ["python3", "-c"]
          args:
            - |
              import time
              chunks = []
              for i in range(12):
                  chunks.append("x" * (5 * 1024 * 1024))
                  print(f"Allocated {(i + 1) * 5} MiB", flush=True)
                  time.sleep(1)
              print("Loop complete.", flush=True)
              while True:
                  time.sleep(30)
          resources:
            requests:
              memory: "16Mi"
              cpu: "50m"
            limits:
              memory: "32Mi"
              cpu: "200m"
EOF

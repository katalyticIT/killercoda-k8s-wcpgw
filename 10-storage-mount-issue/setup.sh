#!/bin/bash
set -euo pipefail

mkdir -p /var/lib/wcpgw/metrics

kubectl create namespace wcpgw-storage --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: PersistentVolume
metadata:
  name: wcpgw-metrics-pv
spec:
  capacity:
    storage: 1Gi
  accessModes:
    - ReadWriteOnce
  persistentVolumeReclaimPolicy: Retain
  storageClassName: standard
  hostPath:
    path: /var/lib/wcpgw/metrics
    type: DirectoryOrCreate
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: metrics-pvc
  namespace: wcpgw-storage
spec:
  accessModes:
    - ReadWriteOnce
  storageClassName: fast-storage-nonexistent
  resources:
    requests:
      storage: 500Mi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: metrics-collector
  namespace: wcpgw-storage
  labels:
    app: metrics-collector
spec:
  replicas: 1
  selector:
    matchLabels:
      app: metrics-collector
  template:
    metadata:
      labels:
        app: metrics-collector
    spec:
      containers:
        - name: collector
          image: busybox:1.36
          command: ["/bin/sh", "-c"]
          args:
            - |
              while true; do
                date -u +"%Y-%m-%dT%H:%M:%SZ sample" >> /var/lib/metrics/samples.log
                sleep 5
              done
          volumeMounts:
            - name: metrics-data
              mountPath: /var/lib/metrics
      volumes:
        - name: metrics-data
          persistentVolumeClaim:
            claimName: metrics-pvc
EOF
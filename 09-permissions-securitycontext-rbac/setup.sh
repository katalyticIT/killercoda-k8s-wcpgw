#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-perms --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: ServiceAccount
metadata:
  name: audit-sa
  namespace: wcpgw-perms
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: audit-pod-reader
  namespace: wcpgw-perms
rules:
  - apiGroups: [""]
    resources: ["pods"]
    verbs: ["get", "list"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: audit-pod-reader-binding
  namespace: wcpgw-perms
subjects:
  - kind: ServiceAccount
    name: audit-sa
    namespace: wcpgw-perms
roleRef:
  kind: Role
  name: audit-pod-reader
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: audit-agent
  namespace: wcpgw-perms
  labels:
    app: audit-agent
spec:
  replicas: 2
  selector:
    matchLabels:
      app: audit-agent
  template:
    metadata:
      labels:
        app: audit-agent
    spec:
      serviceAccountName: audit-sa
      containers:
        - name: agent
          image: busybox:1.36
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
          command: ["/bin/sh", "-c"]
          args:
            - |
              mkdir -p /var/log/audit-agent && echo "started" > /var/log/audit-agent/audit.log
              while true; do
                date -u +"%Y-%m-%dT%H:%M:%SZ heartbeat" >> /var/log/audit-agent/audit.log
                sleep 5
              done
EOF
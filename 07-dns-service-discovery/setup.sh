#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-dns --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: inventory-api
  namespace: wcpgw-dns
  labels:
    app: inventory-api
spec:
  replicas: 2
  selector:
    matchLabels:
      app: inventory-api
  template:
    metadata:
      labels:
        app: inventory-api
    spec:
      containers:
        - name: api
          image: python:3.11-alpine
          command: ["python3", "-c"]
          args:
            - |
              from http.server import BaseHTTPRequestHandler, HTTPServer

              class Handler(BaseHTTPRequestHandler):
                  def do_GET(self):
                      self.send_response(200)
                      self.end_headers()
                      self.wfile.write(b"inventory-ok\n")
                  def log_message(self, format, *args):
                      return

              HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
          ports:
            - containerPort: 8080
---
apiVersion: v1
kind: Service
metadata:
  name: inventory-api
  namespace: wcpgw-dns
spec:
  selector:
    app: inventory-api-v99
  ports:
    - name: http
      port: 80
      targetPort: 8080
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: caller-client
  namespace: wcpgw-dns
  labels:
    app: caller-client
spec:
  replicas: 1
  selector:
    matchLabels:
      app: caller-client
  template:
    metadata:
      labels:
        app: caller-client
    spec:
      containers:
        - name: client
          image: busybox:1.36
          command: ["/bin/sh", "-c"]
          args:
            - |
              while true; do
                wget -qO- -T 2 http://inventory-api || echo "FAILED reaching http://inventory-api"
                sleep 5
              done
EOF
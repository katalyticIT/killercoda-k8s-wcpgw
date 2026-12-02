#!/bin/bash
set -euo pipefail

kubectl create namespace wcpgw-ingress --dry-run=client -o yaml | kubectl apply -f -

if ! kubectl get namespace ingress-nginx >/dev/null 2>&1; then
  kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/baremetal/deploy.yaml >/dev/null 2>&1 || true
fi

kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=180s >/dev/null 2>&1 || true

TMP_DIR=$(mktemp -d)
openssl req -x509 -newkey rsa:2048 -nodes \
  -keyout "$TMP_DIR/tls.key" \
  -out "$TMP_DIR/tls.crt" \
  -days 30 \
  -subj "/CN=portal.wcpgw.local/O=wcpgw" >/dev/null 2>&1

kubectl create secret tls portal-tls \
  --namespace=wcpgw-ingress \
  --cert="$TMP_DIR/tls.crt" \
  --key="$TMP_DIR/tls.key" \
  --dry-run=client -o yaml | kubectl apply -f -

rm -rf "$TMP_DIR"

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal-web
  namespace: wcpgw-ingress
  labels:
    app: portal-web
spec:
  replicas: 2
  selector:
    matchLabels:
      app: portal-web
  template:
    metadata:
      labels:
        app: portal-web
    spec:
      containers:
        - name: web
          image: python:3.11-alpine
          command: ["python3", "-c"]
          args:
            - |
              from http.server import BaseHTTPRequestHandler, HTTPServer

              class Handler(BaseHTTPRequestHandler):
                  def do_GET(self):
                      self.send_response(200)
                      self.end_headers()
                      self.wfile.write(b"portal-ok\n")
                  def log_message(self, format, *args):
                      return

              HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
          ports:
            - containerPort: 8080
---
apiVersion: v1
kind: Service
metadata:
  name: portal-web
  namespace: wcpgw-ingress
spec:
  selector:
    app: portal-web
  ports:
    - name: http
      port: 80
      targetPort: 8080
---
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: portal-ingress
  namespace: wcpgw-ingress
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - portal.wcpgw.local
      secretName: portal-tls
  rules:
    - host: portal.wcpgw.local
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: portal-web
                port:
                  number: 8080
EOF
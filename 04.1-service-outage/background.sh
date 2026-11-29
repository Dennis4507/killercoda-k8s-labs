#!/bin/bash
set -euo pipefail

# Background work is intentionally invisible to the learner.
# Prepare a HEALTHY Deployment and a Service, then introduce an isolated Lab 04 fault.
kubectl create namespace network-lab --dry-run=client -o yaml | kubectl apply -f -

cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
  namespace: network-lab
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
        - name: nginx
          image: nginx:stable-alpine
          ports:
            - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: web-service
  namespace: network-lab
spec:
  type: ClusterIP
  selector:
    app: web-app
  ports:
    - name: http
      port: 80
      targetPort: 80
---
apiVersion: v1
kind: Pod
metadata:
  name: toolbox
  namespace: network-lab
spec:
  restartPolicy: Never
  containers:
    - name: toolbox
      image: busybox:1.36
      command: ["sleep", "3600"]
EOF

kubectl rollout status -n network-lab deployment/web-app --timeout=240s
kubectl wait -n network-lab pod/toolbox --for=condition=Ready --timeout=180s

# Introduce one deliberate fault, limited to concepts already taught in Lab 04.
kubectl patch svc web-service -n network-lab --type=json -p='[{"op":"replace","path":"/spec/ports/0/targetPort","value":8080}]'

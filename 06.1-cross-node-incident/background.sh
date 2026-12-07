#!/bin/bash
set -euo pipefail

# Bootstrap a controlled cross-Node connectivity incident in the temporary sandbox.
for i in $(seq 1 60); do
  if kubectl get nodes >/dev/null 2>&1 && [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c ' Ready ' || true)" -ge 2 ]; then break; fi
  sleep 3
done
kubectl wait --for=condition=Ready nodes --all --timeout=180s
mapfile -t node_names < <(kubectl get nodes -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}')
control_node=""
worker_node=""
for node in "${node_names[@]}"; do
  if kubectl get node "$node" -o jsonpath='{.metadata.labels.node-role\.kubernetes\.io/control-plane}' 2>/dev/null | grep -q .; then control_node="$node"; fi
done
if [ -z "$control_node" ]; then
  for node in "${node_names[@]}"; do
    if [[ "$node" == *control* || "$node" == *master* ]]; then control_node="$node"; break; fi
  done
fi
test -n "$control_node"
for node in "${node_names[@]}"; do
  if [ "$node" != "$control_node" ]; then worker_node="$node"; break; fi
done
test -n "$worker_node"
kubectl create namespace safari-net --dry-run=client -o yaml | kubectl apply -f -

cat > /tmp/lab061-apps.yaml <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: fastapi-backend
  namespace: safari-net
  labels:
    app: safari-api
spec:
  nodeSelector:
    kubernetes.io/hostname: ${worker_node}
  containers:
    - name: http
      image: nginx:stable-alpine
      ports:
        - containerPort: 80
---
apiVersion: v1
kind: Pod
metadata:
  name: frontend-client
  namespace: safari-net
  labels:
    app: safari-web
spec:
  nodeSelector:
    kubernetes.io/hostname: ${control_node}
  tolerations:
    - key: node-role.kubernetes.io/control-plane
      operator: Exists
      effect: NoSchedule
    - key: node-role.kubernetes.io/master
      operator: Exists
      effect: NoSchedule
  containers:
    - name: curl
      image: curlimages/curl:8.11.1
      command: ["sleep","3600"]
---
apiVersion: v1
kind: Service
metadata:
  name: safari-api
  namespace: safari-net
spec:
  type: ClusterIP
  selector:
    app: safari-api
  ports:
    - name: http
      port: 80
      targetPort: 80
EOF
kubectl apply -f /tmp/lab061-apps.yaml
kubectl wait pod/fastapi-backend -n safari-net --for=condition=Ready --timeout=240s
kubectl wait pod/frontend-client -n safari-net --for=condition=Ready --timeout=240s

# Check the path works before applying the planned incident.
baseline=0
for i in $(seq 1 30); do
  if kubectl exec -n safari-net frontend-client -- curl -fsS --max-time 5 http://safari-api.safari-net.svc.cluster.local >/dev/null 2>&1; then baseline=1; break; fi
  sleep 2
done
test "$baseline" = 1

# Start from an explicitly restrictive policy with the intended authorization misconfigured.
cat > /tmp/lab061-policy.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: safari-api-access
  namespace: safari-net
spec:
  podSelector:
    matchLabels:
      app: safari-api
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: safari-frontend
      ports:
        - protocol: TCP
          port: 80
EOF
kubectl apply -f /tmp/lab061-policy.yaml
# Background setup succeeds; the participant must investigate and repair.

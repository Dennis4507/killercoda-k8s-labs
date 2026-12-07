#!/bin/bash
set -euo pipefail
ns=safari-net
# Both workloads need to exist and be on different Nodes.
client_node=$(kubectl get pod frontend-client -n "$ns" -o jsonpath='{.spec.nodeName}')
backend_node=$(kubectl get pod fastapi-backend -n "$ns" -o jsonpath='{.spec.nodeName}')
test -n "$client_node" && test -n "$backend_node" && test "$client_node" != "$backend_node"

# Students must preserve the network policy rather than removing all protection.
kubectl get networkpolicy safari-api-access -n "$ns" >/dev/null

# Direct remote Pod IP and service routing must both work.
backend_ip=$(kubectl get pod fastapi-backend -n "$ns" -o jsonpath='{.status.podIP}')
test -n "$backend_ip"
kubectl exec -n "$ns" frontend-client -- curl -fsS --connect-timeout 3 --max-time 10 "http://$backend_ip" | grep -q 'Welcome to nginx'
kubectl exec -n "$ns" frontend-client -- curl -fsS --connect-timeout 3 --max-time 10 http://safari-api.safari-net.svc.cluster.local | grep -q 'Welcome to nginx'
echo "PASS: cross-node client reaches backend via direct Pod IP and Service, with NetworkPolicy retained"

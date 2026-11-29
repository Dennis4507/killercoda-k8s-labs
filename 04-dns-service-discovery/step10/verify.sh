#!/bin/bash
set -o pipefail
service_ip=$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.clusterIP}' 2>/dev/null) || exit 1
[ -n "$service_ip" ] || exit 1
dns_output=$(kubectl exec -n network-lab toolbox -- nslookup web-service.network-lab.svc.cluster.local 2>/dev/null) || exit 1
printf '%s\n' "$dns_output" | grep -Fq "Address: $service_ip" || exit 1
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service 2>/dev/null | grep -q 'Welcome to nginx'

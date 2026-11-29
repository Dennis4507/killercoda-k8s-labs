#!/bin/bash
# Use full DNS name to avoid BusyBox nslookup's extra unsuccessful search-suffix lookups.
kubectl exec -n network-lab toolbox -- nslookup web-service.network-lab.svc.cluster.local 2>/dev/null | grep -Eq 'Address: ([0-9]{1,3}\.){3}[0-9]{1,3}' || exit 1
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service 2>/dev/null | grep -q 'Welcome to nginx'

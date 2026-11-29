#!/bin/bash
kubectl exec -n network-lab toolbox -- nslookup web-service >/dev/null 2>&1 || exit 1
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service 2>/dev/null | grep -q 'Welcome to nginx'

#!/bin/bash
test "$(kubectl get deploy web -n ingress-lab -o jsonpath='{.status.readyReplicas}' 2>/dev/null)" = "2" &&
test "$(kubectl get deploy api -n ingress-lab -o jsonpath='{.status.readyReplicas}' 2>/dev/null)" = "1"

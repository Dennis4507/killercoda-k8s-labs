#!/bin/bash
test "$(kubectl get deployment web-app -n network-lab -o jsonpath='{.status.readyReplicas}' 2>/dev/null)" = "2"

#!/bin/bash
test "$(kubectl get networkpolicy block-web -n cross-node -o jsonpath='{.spec.policyTypes[0]}' 2>/dev/null)" = "Ingress" || exit 1
test "$(kubectl get networkpolicy block-web -n cross-node -o jsonpath='{.spec.podSelector.matchLabels.app}' 2>/dev/null)" = "web-cross"

#!/bin/bash
set -e
[ "$(kubectl get pod server -n cross-node -o jsonpath='{.status.phase}' 2>/dev/null)" = "Running" ]
[ "$(kubectl get pod client -n cross-node -o jsonpath='{.status.phase}' 2>/dev/null)" = "Running" ]
a=$(kubectl get pod server -n cross-node -o jsonpath='{.spec.nodeName}')
b=$(kubectl get pod client -n cross-node -o jsonpath='{.spec.nodeName}')
[ -n "$a" ] && [ -n "$b" ] && [ "$a" != "$b" ]

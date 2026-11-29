#!/bin/bash
test "$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.ports[0].targetPort}' 2>/dev/null)" = "8080"

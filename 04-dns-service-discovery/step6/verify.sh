#!/bin/bash
test "$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.ports[0].targetPort}' 2>/dev/null)" = "80" &&
test "$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.selector.app}' 2>/dev/null)" = "web-app"

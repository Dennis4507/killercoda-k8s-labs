#!/bin/bash
test "$(kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.rules[1].http.paths[0].backend.service.name}' 2>/dev/null)" = "missing-api-svc"

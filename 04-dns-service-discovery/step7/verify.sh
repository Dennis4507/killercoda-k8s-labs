#!/bin/bash
n=$(kubectl get endpointslices -n network-lab -l kubernetes.io/service-name=web-service -o jsonpath='{range .items[*].endpoints[*]}{.addresses[0]}{"\n"}{end}' 2>/dev/null | sed '/^$/d' | wc -l)
[ "$n" -ge 2 ]

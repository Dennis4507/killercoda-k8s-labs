#!/bin/bash
test -f /root/web-deployment.yaml || exit 1
grep -q 'name: web-app' /root/web-deployment.yaml &&
grep -q 'namespace: network-lab' /root/web-deployment.yaml

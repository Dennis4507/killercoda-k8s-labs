#!/bin/bash
test -f /root/lab05-apps.yaml &&
grep -q 'name: api-svc' /root/lab05-apps.yaml &&
grep -q 'targetPort: 5678' /root/lab05-apps.yaml

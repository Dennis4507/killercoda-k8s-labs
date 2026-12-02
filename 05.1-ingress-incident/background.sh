#!/bin/bash
set -euo pipefail
# Automated training setup, not visible incident guidance.
kubectl create namespace ingress-lab --dry-run=client -o yaml | kubectl apply -f -
# Obtain the same lab-sized deployments, services, Traefik controller and Ingress from Lab 05.
base=https://raw.githubusercontent.com/Dennis4507/killercoda-k8s-labs/main/05-ingress-routing/manifests
for f in apps traefik ingress; do
  curl -fsSL --retry 4 --retry-delay 2 "${base}/${f}.yaml" -o "/tmp/lab051-${f}.yaml"
  kubectl apply -f "/tmp/lab051-${f}.yaml"
done
kubectl rollout status deployment/web -n ingress-lab --timeout=240s
kubectl rollout status deployment/api -n ingress-lab --timeout=240s
kubectl rollout status deployment/traefik -n ingress-lab --timeout=240s
kubectl run client -n ingress-lab --image=curlimages/curl:8.11.1 --restart=Never --command -- sleep 3600
kubectl wait pod/client -n ingress-lab --for=condition=Ready --timeout=180s
# Allow controller to reconcile after initial setup.
for i in $(seq 1 30); do
  if kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: api.lab.test' --max-time 5 http://traefik 2>/dev/null | grep -q 'API healthy'; then break; fi
  sleep 2
done
# Exactly one deliberate routing issue within the Lab 05 syllabus.
kubectl patch ingress site-routes -n ingress-lab --type=json \
  -p='[{"op":"replace","path":"/spec/rules/1/host","value":"ap1.lab.test"}]'

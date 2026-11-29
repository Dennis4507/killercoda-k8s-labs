# Instructor answer — SPOILER

**Do not read until you've attempted Lab 04.1.**

## Root cause

The Service's `targetPort` was set to `8080`. Nginx listens on `80`. CoreDNS resolves the Service name and EndpointSlices may show healthy Pods, but packets are forwarded to a port without a listener.

## What proves this

```bash
kubectl get pods -n network-lab -o wide
kubectl describe svc web-service -n network-lab
kubectl get endpointslices -n network-lab -l kubernetes.io/service-name=web-service -o wide
kubectl get deployment web-app -n network-lab -o yaml
kubectl exec -n network-lab toolbox -- nslookup web-service.network-lab.svc.cluster.local
kubectl exec -n network-lab toolbox -- wget -qO- -T 8 http://web-service
```

In the Service describe output, compare Port (80) with TargetPort (8080). The Nginx container is configured with containerPort 80.

## Minimal fix

```bash
kubectl patch service web-service -n network-lab --type=json -p='[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

## Verify

```bash
kubectl exec -n network-lab toolbox -- wget -qO- -T 8 http://web-service
kubectl get deployment web-app -n network-lab
```

The first command should return a web page containing `Welcome to nginx`. The Deployment should report two ready replicas.

**Why this is a Lab 04 assessment:** All relevant commands, Service port concepts, DNS and EndpointSlices were introduced in the guided lab.

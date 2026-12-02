## Step 8 of 12 — Three tests that answer three different questions

> **Where we are:** Part 4 — Network diagnosis.
>
> **What already exists:** A working direct Pod connection and a working Service connection.
>
> **What we're doing:** Learn how to isolate the broken layer if an incident happens.

### Test A — Does the remote Pod answer directly?

```bash
SERVER_IP=$(kubectl get pod server -n cross-node -o jsonpath='{.status.podIP}')
kubectl exec -n cross-node client -- curl -fsS --max-time 8 http://$SERVER_IP
```

**What this proves:** The server application and the **direct route to its Pod IP** work. No Service name or ClusterIP is involved.

### Test B — Can DNS find the Service?

```bash
kubectl exec -n cross-node client -- \
  curl -v --max-time 8 http://cross-web
```

**Look for:** In curl's verbose output, an IP address for `cross-web`, followed by the HTTP request and response. Curl performs name resolution and then opens a network connection; a successful response proves more than DNS alone.

### Test C — Do Kubernetes objects agree about the backend?

```bash
kubectl describe service cross-web -n cross-node
kubectl get endpointslices -n cross-node \
  -l kubernetes.io/service-name=cross-web -o wide
kubectl get pods -n cross-node --show-labels
```

**What this tells you:** Service selector, Service port, targetPort, matching backend Pod IP and Pod labels.

### Troubleshooting logic

- **Pod IP works, Service name fails:** Check DNS, Service selector, endpoints and Service dataplane.
- **Pod IP fails too:** Check Pod readiness/listening port, Cilium connectivity, policies and underlying Node network.
- **Name resolves but HTTP fails:** DNS is not enough; investigate packet reachability and application listener.

**Memory sentence:** A successful DNS lookup is not the same as a successful application connection.

Click Continue.
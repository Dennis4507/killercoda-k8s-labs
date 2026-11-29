## Step 12 of 12 — Fix the wrong target port and prove recovery

> **Where:** Repair and verify. **Goal:** Confirm that DNS, backend discovery, HTTP traffic and Deployment health all work.

Restore targetPort 80:

```bash
kubectl patch service web-service -n network-lab \
  --type=json -p='[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

Now test each stage:

```bash
kubectl exec -n network-lab toolbox -- nslookup web-service
kubectl get svc web-service -n network-lab -o wide
kubectl get endpointslices -n network-lab \
  -l kubernetes.io/service-name=web-service -o wide
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service
kubectl rollout status deployment/web-app -n network-lab --timeout=30s
```

**Expected:** DNS returns the Service's ClusterIP; EndpointSlices show matching backend Pod addresses; Nginx responds with its welcome page; Deployment reports a successful rollout.

### Command memory map

| Need | Command | How to interpret |
|---|---|---|
| List Pods, IPs and Nodes | `kubectl get pods -n network-lab -o wide` | What runs where |
| Show Pod labels | `kubectl get pods -n network-lab --show-labels` | Match labels against Service selectors |
| Explain an unhealthy Pod | `kubectl describe pod POD -n network-lab` | Events, status and Last State |
| See application output | `kubectl logs POD -n network-lab` | Standard output/error |
| See previous crashed container output | `kubectl logs POD -n network-lab --previous` | Earlier terminated instance, if available |
| See Service selector and ports | `kubectl describe svc web-service -n network-lab` | Does the Service target the right group and port? |
| See selected backends | `kubectl get endpointslices -n network-lab -l kubernetes.io/service-name=web-service` | Backend addresses and readiness |
| Check Service DNS | `kubectl exec -n network-lab toolbox -- nslookup web-service` | Does the name resolve? |
| Test HTTP | `kubectl exec -n network-lab toolbox -- wget -qO- http://web-service` | Does the whole internal request work? |
| Verify rollout | `kubectl rollout status deployment/web-app -n network-lab` | Are updated replicas available? |

### What you learned

**Fault A:** A typo in a Service name makes DNS lookup fail even while the actual Service and Pods are healthy.

**Fault B:** A wrong Service targetPort breaks HTTP even though the Service name still resolves and Pods remain healthy.

**Professional troubleshooting rule:** Find the first broken layer, explain what proves the cause, change that layer only, and verify from the client's perspective.

Click **Check** to complete Lab 04.

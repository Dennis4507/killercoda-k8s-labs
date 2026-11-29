## Step 11 of 12 — Fault B: the Service points to the wrong container port

> **Where:** Break and diagnose a real Kubernetes networking configuration problem. **Goal:** Understand why healthy DNS does not guarantee healthy HTTP.

Change **only** the Service target port from 80 to 8080:

```bash
kubectl patch service web-service -n network-lab \
  --type=json -p='[{"op":"replace","path":"/spec/ports/0/targetPort","value":8080}]'
kubectl describe svc web-service -n network-lab
```

The Service still accepts traffic on **port 80**, but its forwarding configuration now directs traffic to **port 8080 inside the Nginx Pods**. Nginx listens on **port 80**.

Separate the two tests:

```bash
kubectl exec -n network-lab toolbox -- nslookup web-service
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service
```

**Expected:** The DNS query succeeds; the HTTP request fails. That tells us the Service name exists and resolves but the HTTP network path is broken.

Now investigate the exact Kubernetes configuration:

```bash
kubectl describe svc web-service -n network-lab
kubectl get deployment web-app -n network-lab -o yaml
kubectl get endpointslices -n network-lab \
  -l kubernetes.io/service-name=web-service -o wide
kubectl get pods -n network-lab -o wide
```

**How to read it:** The Service's targetPort is 8080; our Nginx process listens on 80. EndpointSlices can still list matching healthy Pods even while the target port is wrong. **An EndpointSlice records addresses and conditions; it does not physically forward packets.** kube-proxy or equivalent technology programs the network forwarding rules.

**Memory sentence:** Name resolves + Pods healthy + HTTP fails = check Service port, targetPort, app listener, NetworkPolicies and routes.

Click **Check** when you have seen the broken HTTP request.

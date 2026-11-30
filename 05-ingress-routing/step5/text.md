## Step 5 of 12 — Test the backends before adding the front door

> **Where we are:** Part 2 — Internal networking.
>
> **What exists:** Web Pods, API Pod and two ClusterIP Services.
>
> **Our job:** Confirm each application works *without* Ingress. This gives us a healthy baseline.

### Command 1 — Create a diagnostic client Pod

```bash
kubectl run client -n ingress-lab --image=curlimages/curl:8.11.1 \
  --restart=Never --command -- sleep 3600
kubectl wait pod/client -n ingress-lab --for=condition=Ready --timeout=180s
```

**Why create a client?** Imagine the client is another application inside our Kubernetes building. It can call the web and API Services like a real microservice would.

### Command 2 — Test the Nginx Service

```bash
kubectl exec -n ingress-lab client -- curl -sS http://web-svc
```

**How to read it:** `exec` runs `curl` inside the client container; `-sS` hides the progress meter but still shows errors; `http://web-svc` asks DNS to resolve the Service and sends an HTTP request.

**Expected:** HTML containing `Welcome to nginx!`.

### Command 3 — Test the API Service

```bash
kubectl exec -n ingress-lab client -- curl -sS http://api-svc
```

**Expected:** `API healthy`.

### Command 4 — Check discovered backends

```bash
kubectl get endpointslices -n ingress-lab -o wide
```

**Why?** EndpointSlices store the discovered Pod addresses used by Services. They do **not** act as reverse proxies or forward packets themselves.

**What you now know:** Both applications work inside the cluster. If Ingress fails later, you can compare it against this known-good baseline.

Click Check.
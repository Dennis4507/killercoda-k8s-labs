## Step 9 of 12 — How would an outside user reach the same Ingress?

> **Where we are:** Part 4 — Connect this lab to real cloud architecture.
>
> **What exists:** Traefik routes both applications correctly inside the cluster.
>
> **Our job:** Understand the *outside-to-inside* journey without needing a paid cloud account.

### First, inspect the two kinds of Services

```bash
kubectl get svc -n ingress-lab -o wide
```

**Look for:**
- `traefik`: **NodePort** 30080. It is the entry into our lab's controller from a reachable Node IP.
- `web-svc` and `api-svc`: **ClusterIP**. Their purpose is *inside* the cluster, behind Traefik.

### Option A — What happens in Killercoda?

```text
Caller -> Node IP:30080 -> Traefik Service -> Traefik Pod
       -> Ingress Host rule -> backend Service -> backend Pod
```

A NodePort opens a numbered service port on reachable Nodes. Whether the playground allows you to reach it from the browser depends on its networking and proxy setup.

### Option B — What often happens on AWS EKS / Azure AKS / GCP GKE?

```text
Browser
  -> public DNS resolves domain name
  -> cloud load balancer public address
  -> cloud load balancer forwards to controller entry point
  -> Traefik controller
  -> Ingress host/path rule
  -> application Service
  -> Pod
```

**What the pieces do:**
- **Public DNS** maps the domain name to a reachable address.
- **Cloud load balancer** provides an external network entry and distributes requests among healthy targets.
- **Ingress controller** reads HTTP Host/path and chooses an internal Kubernetes Service.
- **Service** represents a stable destination for a changing set of Pod IPs.

A cloud LoadBalancer-type Service *can* automatically request a provider load balancer when supported by the cloud integration. Our Killercoda cluster does **not** create an AWS or Azure load balancer when you type `type: LoadBalancer`.

### Important distinction: Layers

**DNS** finds the entry IP. **Load balancing / NodePort** admits traffic to the controller. **Ingress** chooses the application based on HTTP. **Service routing** chooses the destination Pod.

### Quick check

```bash
kubectl get ingress site-routes -n ingress-lab -o yaml
kubectl describe svc traefik -n ingress-lab
```

Can you point to the `host` rules and the NodePort `30080`? If yes, continue.

Click Continue.
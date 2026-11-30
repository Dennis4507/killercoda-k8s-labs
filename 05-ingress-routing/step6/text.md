## Step 6 of 12 — Install the Ingress controller

> **Where we are:** Part 3 — Add the front door.
>
> **What exists:** Two working internal applications. There is still no front-door reverse proxy for this lab.
>
> **Our job:** Install Traefik, which will read Ingress rules and act as our reverse proxy.

### First, distinguish the three objects

- **Ingress controller (Traefik Pod):** A real running program that accepts HTTP connections and forwards them.
- **Ingress resource:** The routing instructions, such as "web.lab.test goes to web-svc".
- **IngressClass:** Identifies which controller should process those instructions.

We need **Traefik Deployment + access permissions + a Service**. Permissions matter because Traefik must be able to read Ingresses, Services and EndpointSlices from the Kubernetes API.

### Command 1 — Download the teaching manifest from your public GitHub repository

```bash
curl -fsSL https://raw.githubusercontent.com/Dennis4507/killercoda-k8s-labs/main/05-ingress-routing/manifests/traefik.yaml \
  -o /root/lab05-traefik.yaml
```

**What this does:** `curl` fetches the plain YAML file; `-f` fails if the download returns an HTTP error, `-sS` keeps output tidy while displaying errors, `-L` follows redirects, and `-o` writes to a local file.

**If GitHub download fails:** You can open `manifests/traefik.yaml` in the same GitHub folder and paste the YAML into the Killercoda editor as `/root/lab05-traefik.yaml`. The app in Steps 3–5 remains intact.

### Command 2 — Inspect the file before installing

```bash
grep -E 'kind:|name: traefik|nodePort:|image:|entrypoints.web' /root/lab05-traefik.yaml
```

Read its key objects:
- **ServiceAccount and ClusterRole/ClusterRoleBinding:** Authorize Traefik to watch the Kubernetes resources it needs.
- **IngressClass:** Named `traefik`.
- **Deployment:** Starts the Traefik program.
- **Service type NodePort:** Exposes Traefik on port **30080** on accessible Nodes; internally it forwards from Service port 80 to Traefik container port 8000.

**Why port 30080?** A NodePort makes a service reachable through a Node IP and port, where the cluster's networking allows it. It is not automatically a public load balancer.

### Command 3 — Install and verify

```bash
kubectl apply -f /root/lab05-traefik.yaml
kubectl rollout status deployment/traefik -n ingress-lab --timeout=180s
kubectl get deployment,svc,pods -n ingress-lab -o wide
kubectl get ingressclass
```

**Expected:** Traefik has 1 ready Pod, `traefik` Service has type NodePort and port 30080, and an IngressClass called `traefik` exists.

**Important:** We use Traefik for this lab because the old community ingress-nginx controller was retired in 2026. This is a lab-sized controller installation, not production hardening.

Click Check.
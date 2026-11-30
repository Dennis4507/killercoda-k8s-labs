## Step 1 of 12 — Look at the cluster before changing it

> **Where we are:** Part 1 — Understand the environment.
>
> **What exists:** A Killercoda cluster. We have not installed our own application.
>
> **Our job:** Identify the machines and check whether an Ingress controller is already running.

### Command 1 — List the machines

```bash
kubectl get nodes -o wide
```

**Read the command:** `kubectl` talks to the Kubernetes API Server; `get` asks for information; `nodes` means cluster machines; `-o wide` adds details such as IP addresses.

**What you should see:** A Ready `controlplane` and worker `node01` (exact names may vary).

### Command 2 — Is an Ingress controller installed?

```bash
kubectl get ingressclass
kubectl get pods -A
```

**What these commands do:** An **IngressClass** identifies which controller should handle an Ingress. The Pods list helps you see whether a controller such as Traefik is already deployed.

**Key concept:** An **Ingress object** is a routing instruction, like a sign saying "send web.lab.test to web-svc." An **Ingress controller** is the actual program (reverse proxy) that reads the instructions and handles HTTP requests. **An Ingress without a controller does not route traffic.**

**Why we use Traefik:** We will install a small Traefik controller specifically for this lab, so we do not depend on whatever might already be installed.

**What you now know:** Which Nodes exist and whether Ingress support needs to be installed.

Click Continue.
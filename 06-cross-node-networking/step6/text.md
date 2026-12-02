## Step 6 of 12 — Which networks carried that request?

> **Where we are:** Part 3 — Understand the path.
>
> **What exists:** A successful HTTP request between Pods on different Nodes.
>
> **What we're doing:** Distinguish the machines' network addresses from the Pod network addresses and inspect Cilium without changing its configuration.

### Command 1: compare addresses

```bash
kubectl get nodes -o wide
kubectl get pods -n cross-node -o wide
```

**What to compare:** Nodes typically have IPs in one range (for example 172.30.x.x). Pods often have IPs in another (for example 192.168.x.x). The Node IP belongs to the underlying host network; the Pod IP belongs to the Kubernetes Pod network.

### Command 2: see the Cilium agents

```bash
kubectl get pods -n kube-system -o wide
```

**What to notice:** Cilium agents run on the Nodes. They are part of the infrastructure that connects Pods. They do not replace the Kubernetes API Server or Scheduler.

### Command 3: inspect the Cilium configuration (read-only)

```bash
kubectl get configmap cilium-config -n kube-system -o yaml
```

**Why read the config?** Cilium supports different routes for packets between Nodes:

- **Encapsulation/overlay:** The original Pod packet is wrapped in another network packet, often VXLAN or Geneve, so the underlying Nodes can deliver it.
- **Native routing:** Cilium and the underlying network route Pod packets without encapsulating them.

**Do not assume which mode this cluster uses.** The exact config keys and visibility depend on the Cilium version and installation. If the ConfigMap isn't present or doesn't show the route mode, that's an observation—not permission to guess.

### The critical distinction

**CNI (Cilium)** is a network implementation; **Pod IP** is the address of an application endpoint; **Node IP** is the address of the underlying Linux host. The request travels over the Node network, regardless of how Cilium exposes the Pod network.

Click Continue.
## Step 1 of 12 — Identify the two machines

> **Where we are:** Part 1 — Look at the cluster.
>
> **What already exists:** Kubernetes itself, running on at least two Linux Nodes.
>
> **What we're doing:** Find the Node IP addresses before adding Pods.

### Command 1: list Nodes

```bash
kubectl get nodes -o wide
```

**Read the command:** `kubectl` asks the Kubernetes API Server; `get` means "show me"; `nodes` means the machines that run containers; `-o wide` adds IP and system information.

**What you should see:** Usually `controlplane` and `node01`, with addresses similar to 172.30.1.2 and 172.30.2.2. Your addresses may differ.

### Command 2: inspect Cilium

```bash
kubectl get pods -n kube-system -o wide
```

**Look for:** Pods named `cilium-...`, often one per Node. **Cilium** is the CNI (Container Network Interface) implementation that connects Kubernetes Pods and can apply network policies.

**Two different kinds of IPs:**
- **Node IP:** The IP of a Linux machine or VM on the cluster's underlying network.
- **Pod IP:** The address used by a specific application Pod on the Kubernetes Pod network.

**Memory sentence:** Two Nodes can communicate over the *underlying network*, while Cilium makes the *Pod network* work across them.

Click Continue.
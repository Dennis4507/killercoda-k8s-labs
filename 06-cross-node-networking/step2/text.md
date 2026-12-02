## Step 2 of 12 — Set up the training area

> **Where we are:** Part 1 — Preparation.
>
> **What exists:** Two Nodes and their Cilium agents.
>
> **What we're doing:** Create the `cross-node` namespace and inspect where Pods are allowed to run.

### Command 1

```bash
kubectl create namespace cross-node
kubectl get namespace cross-node
```

**What this does:** Creates a folder-like Kubernetes grouping area; it does not create any applications yet.

### Command 2: show labels and scheduling restrictions

```bash
kubectl get nodes --show-labels
kubectl describe node controlplane
```

**What to look for:** Each Node usually has a `kubernetes.io/hostname` label. The control-plane Node may have a `NoSchedule` **taint**: a protective restriction that keeps ordinary application Pods off that Node.

### Why this lab uses a toleration

We need **one Pod on controlplane and another on node01** so traffic definitely crosses between machines. Our client Pod will explicitly **tolerate** the control-plane restriction. This is safe in a temporary sandbox but not a reason to run production workloads on control-plane Nodes.

**Definitions:**
- **nodeSelector:** A Pod request to run on a Node with a particular label.
- **taint:** A Node restriction that can repel Pods.
- **toleration:** A Pod declaration that allows scheduling despite a matching taint. It does **not** by itself guarantee the Node will be chosen.

**Expected:** Namespace exists, Nodes are Ready.

Click Check.
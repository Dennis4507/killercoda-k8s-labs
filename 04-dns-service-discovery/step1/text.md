## Step 1 of 12 — What does each command ask Kubernetes?

> **Where:** Build. Nothing created yet. **Goal:** Understand the command grammar and find out which Nodes exist.

Run:

~~~bash
kubectl get nodes -o wide
kubectl get pods -A
kubectl config current-context
~~~

**Word by word:**
- **kubectl:** The Kubernetes command-line client. It sends authenticated requests to the **API Server**.
- **get:** Ask the API Server to list or display objects; it does not change objects.
- **nodes:** The machine objects. Each is a Linux computer or virtual machine that belongs to the cluster.
- **-o wide:** Ask for extra columns, often including Node IP and image/host details.
- **pods:** Ask for Pod objects; **-A** means all namespaces.
- **config current-context:** Find which cluster/context kubectl currently targets. This matters greatly when working with several clusters.

**What to observe:** At least one Ready Node, often controlplane and node01. You may see kube-system Pods such as **coredns**. CoreDNS is the internal DNS server that will resolve our Service name.

**Question to think about:** Did any command contact an application Pod? No. These are *management requests to the Kubernetes API Server*.

**Memory sentence:** get = observe; describe = explain; logs = application output; exec = run a command inside a container; apply = submit desired objects.

Click Continue.

## Step 4 of 12 — Ask the Scheduler to place both Pods

> **Where we are:** Part 2 — Deploy.
>
> **What exists:** YAML instructions saved on disk.
>
> **What we're doing:** Create both Pods and verify they landed on different machines.

```bash
kubectl apply -f /root/lab06-pods.yaml
kubectl wait pod/server -n cross-node --for=condition=Ready --timeout=180s
kubectl wait pod/client -n cross-node --for=condition=Ready --timeout=180s
kubectl get pods -n cross-node -o wide
```

### Read the commands

- **apply -f:** Sends the desired Pod objects to the API Server.
- **wait --for=condition=Ready:** Waits until a Pod is ready. This is stronger than merely seeing an object exists.
- **get pods -o wide:** Shows Pod IP and **NODE** columns in addition to status.

### Expected output (addresses vary)

```text
NAME     READY   STATUS    IP               NODE
client   1/1     Running   192.168.x.y      controlplane
server   1/1     Running   192.168.x.z      node01
```

**What happened behind the scenes:** Scheduler examined nodeSelector, taints/tolerations and available resources. Once a Node was selected, its **kubelet** asked the container runtime to start the container. **Cilium** helped set up each Pod's network interface and connectivity.

### If a Pod says Pending

```bash
kubectl describe pod client -n cross-node
kubectl describe pod server -n cross-node
```

Look at **Events**. If the hostname is different in your cluster, edit the YAML to match the actual label and reapply. Do not remove control-plane taints globally.

**What you now have:** Two healthy Pods on different Nodes.

Click Check.
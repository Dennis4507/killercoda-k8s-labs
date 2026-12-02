## Step 5 of 12 — Talk to a Pod on another Node

> **Where we are:** Part 3 — Trace the network.
>
> **What exists:** Client on `controlplane`; Nginx server on `node01`.
>
> **What we're doing:** Send an HTTP request **directly to the server's Pod IP**.

### Command 1: find the destination IP

```bash
SERVER_IP=$(kubectl get pod server -n cross-node -o jsonpath='{.status.podIP}')
echo "Server Pod IP: $SERVER_IP"
```

**Read the command:** `kubectl get pod` reads the server Pod object; `-o jsonpath` extracts just its IP field; `$(...)` stores that value in a shell variable. `echo` prints it.

### Command 2: send a real request FROM the client Pod

```bash
kubectl exec -n cross-node client -- \
  curl -fsS --max-time 8 http://$SERVER_IP
```

**Read it:** `exec` runs `curl` inside the client. The `--` separator means what follows executes in the container. `$SERVER_IP` is substituted on your terminal *before* kubectl executes.

**Expected:** HTML containing `Welcome to nginx!`.

### Why this is a cross-Node request

```text
Client container on controlplane
  -> client's Pod network interface
  -> Cilium / Node networking
  -> underlying link between controlplane and node01
  -> Cilium / Node networking on node01
  -> server Pod network interface
  -> Nginx listening at server-Pod-IP:80
```

**What each arrow means:** A packet leaves a Linux network namespace, is routed or encapsulated as required by Cilium's configured mode, travels across the Node network, and is delivered to the remote Pod.

**Important:** We have not used a Service or DNS at all; this test proves **direct cross-Node Pod IP connectivity**.

Click Check.
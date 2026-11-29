## Step 8 of 12 — Call the Nginx Service from another Pod

> **Where we are:** Part 1, Build. The two Nginx Pods are running, and a Service called `web-service` has been created.
>
> **What exists so far:** Two Nginx Pods, one Service and an EndpointSlice listing the two Pod addresses.
>
> **What we do now:** Start a small helper Pod. From inside it, look up the Service's address and send the Nginx application a real HTTP request.

### Why do we need a helper Pod?

Imagine two offices inside the same building:

- **Nginx office:** Where two employees (our Nginx Pods) answer visitors' questions.
- **Toolbox office:** A separate employee who wants to telephone Nginx.

If we run the test **inside the toolbox Pod**, we are testing the connection like another application inside Kubernetes would use it. This is more useful than testing only from the control-plane terminal.

### Command 1 — Create the helper Pod

```bash
kubectl run toolbox -n network-lab \
  --image=busybox:1.36 \
  --restart=Never --command -- sleep 3600
```

**What this command means, piece by piece:**

- `kubectl run toolbox`: Ask Kubernetes to create a Pod named **toolbox**.
- `-n network-lab`: Put it in the same namespace as Nginx and our Service.
- `--image=busybox:1.36`: Use a tiny Linux container with useful networking commands, including `nslookup` and `wget`.
- `--restart=Never`: Do not automatically restart this stand-alone Pod's container if it exits.
- `--command -- sleep 3600`: Run `sleep` inside the container, keeping it alive for approximately an hour while we test connections.

**Expected response:**

```text
pod/toolbox created
```

If you already created the toolbox earlier, **do not create it again**. Continue to the next command.

### Command 2 — Wait until the helper is ready

```bash
kubectl wait -n network-lab --for=condition=Ready pod/toolbox --timeout=150s
```

**What this does:** Kubernetes checks whether the toolbox Pod has started. The command waits for it to become Ready (up to 150 seconds).

**Expected response:**

```text
pod/toolbox condition met
```

If it is not ready, run `kubectl describe pod toolbox -n network-lab` and read the **Events** at the bottom.

### Command 3 — Ask the phone book for the Service address

```bash
kubectl exec -n network-lab toolbox -- nslookup web-service.network-lab.svc.cluster.local
```

**What this means, piece by piece:**

- `kubectl exec`: Run a command **inside an existing Pod**.
- `-n network-lab toolbox`: Pick the toolbox Pod in our namespace.
- `--`: The command after this symbol runs *inside* toolbox.
- `nslookup`: Ask the cluster's DNS server to translate a name into an IP address.
- `web-service.network-lab.svc.cluster.local`: The full name of our Service. It means **Service name** → **namespace** → **Kubernetes Service** → **cluster domain**.

**Expected response (your exact IP will vary):**

```text
Server: 10.96.0.10
Name: web-service.network-lab.svc.cluster.local
Address: 10.96.224.100
```

**How to read it:** CoreDNS answered that our Service's fixed internal address is **10.96.224.100**. This is its **ClusterIP**, not either of the Nginx Pod IPs.

> **Important BusyBox detail:** If you instead try `nslookup web-service`, BusyBox may show the correct address **and** extra `NXDOMAIN` errors for other search names. The name can work even if that command exits with an error. To avoid confusion, use the full name shown above. The lab's Check script has been updated accordingly.

### Command 4 — Actually contact the Nginx application

```bash
kubectl exec -n network-lab toolbox -- wget -qO- http://web-service
```

**What this means:**

- `wget`: Send an HTTP request, like a simple browser.
- `-q`: Do not print progress messages.
- `-O-`: Print the returned web page into the terminal.
- `http://web-service`: Contact the Service by its **short name**. This works because toolbox and web-service share the namespace network-lab.

**Expected response:** You should see HTML containing:

```text
Welcome to nginx!
```

### What actually happened? Follow the call

1. **Toolbox asked CoreDNS:** “What is the IP address of web-service?”
2. **CoreDNS answered:** “The Service ClusterIP is 10.96.224.100.”
3. **Toolbox sent a request:** To that ClusterIP on port 80.
4. **Cluster network rules selected a backend:** The Service's EndpointSlice lists the Nginx Pods; Cilium or another Service dataplane uses this information to make the connection reach one of the Pod IPs.
5. **One Nginx Pod responded:** The HTML page travelled back to toolbox.

**Important difference:** DNS finds the address; it does not carry the HTTP request. An EndpointSlice stores the backend addresses; it does not move packets by itself.

**What you now have:** A complete, working connection: **toolbox → Service name → CoreDNS/ClusterIP → backend Pod → Nginx reply**.

Click **Check** after the DNS lookup and the web page both work.

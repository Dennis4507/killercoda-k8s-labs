## Step 8 of 12 — Make the two real Ingress requests

> **Where we are:** Part 3 — Prove routing.
>
> **What exists:** Client Pod → Traefik Service → Traefik Pod → Ingress routes → two application Services.
>
> **Our job:** Send two requests to the SAME Traefik destination, changing only the Host header.

### Command 1 — Request the website

```bash
kubectl exec -n ingress-lab client -- \
  curl -sS -H 'Host: web.lab.test' http://traefik
```

**Break it down:**
- `exec` runs curl inside the client Pod.
- `-H 'Host: web.lab.test'` adds the HTTP Host header that tells Traefik **which website** the client wants.
- `http://traefik` sends the HTTP request to Traefik's **Kubernetes Service**. This name resolves through CoreDNS.
- Traefik reads the Ingress rule and sends the request to `web-svc`.

**Expected:** HTML with `Welcome to nginx!`.

### Command 2 — Request the API through the SAME entry

```bash
kubectl exec -n ingress-lab client -- \
  curl -sS -H 'Host: api.lab.test' http://traefik
```

**Expected:** `API healthy`.

### What changed between the two calls?

Not the Traefik IP or port. **Only the Host header changed.** That is how one reverse proxy can serve many websites.

### Command 3 — Inspect the controller's logs

```bash
kubectl logs -n ingress-lab deployment/traefik --tail=30
```

**What this proves:** Traefik is a real container processing requests, unlike the Ingress resource, which only holds configuration.

### Optional: test a path from the terminal via NodePort

```bash
kubectl get nodes -o wide
```

If Node networking allows NodePort access from the control-plane terminal, you may try `curl -H 'Host: web.lab.test' http://NODE_IP:30080` after replacing NODE_IP with a reachable Node's address. This is optional; the main **Check** uses the client Pod, which is more predictable in Killercoda.

Click Check.
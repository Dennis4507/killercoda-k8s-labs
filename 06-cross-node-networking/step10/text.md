## Step 10 of 12 — Investigate why two healthy Pods cannot connect

> **Where we are:** Part 5 — Find evidence.
>
> **What already exists:** Server and client Pods, a Service and an intentionally restrictive NetworkPolicy.
>
> **What we're doing:** Collect evidence systematically. Do not repair anything yet.

### Command 1: are the Pods healthy?

```bash
kubectl get pods -n cross-node -o wide
```

**Expected:** Client and server are Running and Ready on different Nodes. This is evidence against an obvious container crash.

### Command 2: does the Service know its backend?

```bash
kubectl describe service cross-web -n cross-node
kubectl get endpointslices -n cross-node \
  -l kubernetes.io/service-name=cross-web -o wide
```

**Expected:** The Service still has a matching backend Pod IP and correct port. That is evidence against a selector/targetPort failure.

### Command 3: what changed in network access permissions?

```bash
kubectl get networkpolicy -n cross-node
kubectl describe networkpolicy block-web -n cross-node
```

**What you should see:** Policy selects `app=web-cross` and allows **no incoming connections**.

### Command 4: repeat the original request

```bash
kubectl exec -n cross-node client -- \
  curl -v --connect-timeout 3 --max-time 7 http://cross-web
```

**Expected:** Failure continues while the policy exists.

### Draw a conclusion from all four clues

- Pod healthy? **Yes.**
- Service and EndpointSlice correct? **Yes.**
- NetworkPolicy selecting server? **Yes.**
- Client connection blocked? **Yes.**

**Likely cause:** The security policy, not the application or DNS.

**Memory sentence:** Always compare **application health**, **Service discovery**, **network reachability** and **policy restrictions** separately.

Click Continue.
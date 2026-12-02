## Step 11 of 12 — Restore connectivity with one targeted change

> **Where we are:** Part 5 — Repair.
>
> **What already exists:** A restrictive NetworkPolicy named `block-web`.
>
> **What we're doing:** Remove the training policy and verify cross-Node connectivity again.

### Command 1: remove the temporary fault

```bash
kubectl delete networkpolicy block-web -n cross-node
```

**Explain it:** `delete networkpolicy` removes only the named security rule. It does **not** delete the server, client, Service, namespace or Cilium agent.

**Production reminder:** In a real system, don't simply delete security policies to make traffic work. Instead, confirm the intended allowed traffic and add the smallest appropriate allow rule. Deleting here is safe because the policy was deliberately created for this temporary learning exercise.

### Command 2: retest the Service

```bash
kubectl exec -n cross-node client -- \
  curl -fsS --max-time 8 http://cross-web
```

**Expected:** Nginx welcome HTML.

### Command 3: retest the direct Pod IP

```bash
SERVER_IP=$(kubectl get pod server -n cross-node -o jsonpath='{.status.podIP}')
kubectl exec -n cross-node client -- \
  curl -fsS --max-time 8 http://$SERVER_IP
```

**Expected:** Nginx welcome HTML.

### Why test both routes?

The first proves **Service DNS + ClusterIP + networking**. The second proves **direct cross-Node Pod IP networking**. Together, they show the application is again reachable through both paths.

**Memory sentence:** Remove the exact fault, then repeat the exact failing request plus an independent control test.

Click Check.
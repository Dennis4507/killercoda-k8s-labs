## Step 11 of 12 — Break a route deliberately

> **Where we are:** Part 5 — Introduce a real fault.
>
> **What exists:** Two healthy apps, two healthy Services, and working routing.
>
> **Our job:** Break one application route while keeping the other one healthy.

We will change the **API Ingress backend Service name** to a Service that does not exist. We do *not* change the API Deployment or delete its Pods.

### Command 1 — Modify the Ingress object

```bash
kubectl patch ingress site-routes -n ingress-lab --type=json \
  -p='[{"op":"replace","path":"/spec/rules/1/http/paths/0/backend/service/name","value":"missing-api-svc"}]'
```

**What this means:**
- `patch` changes one field of a live Kubernetes object.
- `/spec/rules/1` selects the **second** routing rule (arrays start at zero).
- `backend/service/name` is the Service name Traefik will try to use for `api.lab.test`.
- `missing-api-svc` does **not** exist.

### Command 2 — Compare the two requests

```bash
kubectl exec -n ingress-lab client -- \
  curl -sS -i -H 'Host: web.lab.test' http://traefik
kubectl exec -n ingress-lab client -- \
  curl -sS -i -H 'Host: api.lab.test' http://traefik
```

**Expected:** Nginx still works. The API request fails with an HTTP error (the exact status depends on how Traefik handles an unresolved backend).

### Command 3 — Read the proof

```bash
kubectl describe ingress site-routes -n ingress-lab
kubectl get svc -n ingress-lab
kubectl get pods -n ingress-lab
kubectl logs -n ingress-lab deployment/traefik --tail=40
```

**What these show:** Ingress now points to a missing Service, but `api-svc` really exists and the API Pod may still be healthy. The fault is in the **routing instruction**, not in the application.

**Memory sentence:** Healthy app + healthy Service + broken Ingress route = inspect the Ingress's backend name and port first.

Click Check after you have observed the broken API request.
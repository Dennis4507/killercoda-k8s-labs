## Step 12 of 12 — Repair the Ingress and prove recovery

> **Where we are:** Part 5 — Repair and verify.
>
> **What exists:** Nginx works, but the API route points to a nonexistent Service.
>
> **Our job:** Fix **only the wrong Ingress field**, then prove both requests work.

### Command 1 — Correct the backend Service name

```bash
kubectl patch ingress site-routes -n ingress-lab --type=json \
  -p='[{"op":"replace","path":"/spec/rules/1/http/paths/0/backend/service/name","value":"api-svc"}]'
```

**Explain it:** We changed the API Ingress backend from `missing-api-svc` back to the real Service `api-svc`. We did **not** restart, rebuild or replace the API Pods. That makes this a small, targeted repair.

### Command 2 — Test the recovered API route

```bash
kubectl exec -n ingress-lab client -- \
  curl -fsS -H 'Host: api.lab.test' http://traefik
```

**Expected:** `API healthy`.

### Command 3 — Make sure our fix did not break the website

```bash
kubectl exec -n ingress-lab client -- \
  curl -fsS -H 'Host: web.lab.test' http://traefik
```

**Expected:** Nginx welcome HTML.

### Command 4 — Confirm backends and controller are healthy

```bash
kubectl get ingress,svc,deploy,pods -n ingress-lab
kubectl get endpointslices -n ingress-lab -o wide
kubectl rollout status deployment/traefik -n ingress-lab --timeout=30s
```

**Expected:** Traefik, Nginx and API Deployments show available replicas; the two app Services still have backends.

### Command memory map

| Need to investigate | Command | What it tells you |
|---|---|---|
| Are the apps Running? | `kubectl get pods -n ingress-lab` | Pod status |
| Is the reverse proxy running? | `kubectl get deploy traefik -n ingress-lab` | Controller availability |
| What routes are configured? | `kubectl describe ingress site-routes -n ingress-lab` | Host/path and backend |
| Do destination Services exist? | `kubectl get svc -n ingress-lab` | Service names and ports |
| Are the backends discovered? | `kubectl get endpointslices -n ingress-lab` | Pod addresses |
| What did Traefik log? | `kubectl logs deploy/traefik -n ingress-lab` | Controller logs |
| Does Host routing work? | `kubectl exec -n ingress-lab client -- curl -H 'Host: api.lab.test' http://traefik` | HTTP response through Ingress |

**What you now know:** How a controller reads Ingress YAML, how Host headers decide routes, how the reverse proxy connects to a Service, and how to diagnose failures without restarting healthy Pods.

Click Check to complete Lab 05.
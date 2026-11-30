## Step 10 of 12 — Test a common Ingress symptom without changing the cluster

> **Where we are:** Part 5 — Learn the failure clues.
>
> **What exists:** Both Ingress host rules are healthy.
>
> **Our job:** See why a healthy reverse proxy might return `404 Not Found`.

Run:

```bash
kubectl exec -n ingress-lab client -- \
  curl -sS -i -H 'Host: wrong.lab.test' http://traefik
```

**What changed?** The Host header is `wrong.lab.test`, and we never created an Ingress rule for that hostname.

**Expected:** An HTTP response similar to `404 Not Found`, because Traefik received a request but could not find a matching route. Other errors may appear if a separate networking problem exists.

**What this tells us:** A 404 here does not mean Nginx crashed or the API database is offline. The request likely did not match a host/path rule.

Now compare it with a correct request:

```bash
kubectl exec -n ingress-lab client -- \
  curl -sS -i -H 'Host: api.lab.test' http://traefik
```

**Expected:** HTTP success and `API healthy`.

### Inspect the rules that explain the difference

```bash
kubectl describe ingress site-routes -n ingress-lab
```

**Read the host lines:** Only `web.lab.test` and `api.lab.test` are configured. The reverse proxy is not guessing; it is matching your instructions.

**Memory sentence:** Wrong Host/path often means **no matching Ingress route**, not a broken Pod.

Click Continue.
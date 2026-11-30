## Step 7 of 12 — Give Traefik instructions for two websites

> **Where we are:** Part 3 — Write routes.
>
> **What exists:** Two healthy Services and a running Traefik reverse proxy.
>
> **Our job:** Tell Traefik which backend to use when a request arrives.

### Read the plan before creating it

The client sends a **Host header**, like a name printed on an envelope:

- `Host: web.lab.test` → `web-svc` → Nginx
- `Host: api.lab.test` → `api-svc` → API

The names are **illustrative**. There is no need to register them in public DNS for this lab, because our `curl` tests will explicitly set the Host header.

### Command 1 — Write the Ingress YAML

```bash
cat > /root/lab05-ingress.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: site-routes
  namespace: ingress-lab
spec:
  ingressClassName: traefik
  rules:
    - host: web.lab.test
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-svc
                port:
                  number: 80
    - host: api.lab.test
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: api-svc
                port:
                  number: 80
EOF
```

**Read the YAML:**
- `kind: Ingress` = routing instructions, not a new running application.
- `ingressClassName: traefik` = which controller should process this plan.
- `host` = the Host header that must match.
- `path: /`, `pathType: Prefix` = match the requested URL path beginning with `/`.
- `backend.service.name` = the **Kubernetes Service** to send requests to.
- `number: 80` = the port on that **Service**, not necessarily the container port.

### Command 2 — Apply and inspect

```bash
kubectl apply -f /root/lab05-ingress.yaml
kubectl get ingress -n ingress-lab
kubectl describe ingress site-routes -n ingress-lab
```

**Expected:** Both host names appear. `describe` shows their backend Services.

**What you now know:** One entry point can serve several applications, because the reverse proxy reads the request's Host header.

Click Check.
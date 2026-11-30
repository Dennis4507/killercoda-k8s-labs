## Step 2 of 12 — Create the office building for this lab

> **Where we are:** Part 1 — Build our work area.
>
> **What exists:** Kubernetes itself, no Lab 05 application.
>
> **Our job:** Create one namespace and understand how our traffic will travel.

```bash
kubectl create namespace ingress-lab
kubectl get namespace ingress-lab
```

**Command explained:** `create namespace` asks the API Server to create a named group of resources. `ingress-lab` is where our application, Services and Traefik controller will live. `get namespace` verifies it exists.

### Our network design — read each arrow

```text
Outside caller (or our local curl test)
    |
    | HTTP request to an entry address, with Host: web.lab.test
    v
NodePort 30080  --->  traefik Service, port 80
    |
    | Service sends connection to Traefik Pod, port 8000
    v
Traefik reverse proxy (the Ingress controller)
    |
    | Reads Ingress rule: Host web.lab.test -> web-svc:80
    v
web-svc ClusterIP Service
    |
    | Selects matching healthy Nginx Pod endpoint, targetPort 80
    v
Nginx Pod  --->  HTTP response returns to the caller
```

**What's new since Lab 04?** In Lab 04 the client directly called an application Service. Here we put **Traefik in front of two Services**. The client can use the same entry point but select a different application using the **Host header**.

**Important:** A NodePort makes a service reachable on a Node's IP and a chosen port *where node networking allows it*. It does not automatically create a cloud load balancer or a public Internet address.

Click Check.
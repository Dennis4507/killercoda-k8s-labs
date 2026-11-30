## Step 3 of 12 — Build the website and API

> **Where we are:** Part 1 — Build.
>
> **What exists:** An empty namespace.
>
> **Our job:** Create two separate backends, so an Ingress has somewhere to send requests.

We will use two lightweight applications:
- **web:** Nginx on container port 80, with two Pod replicas.
- **api:** A tiny HTTP application on container port 5678. It returns the words `API healthy`.

### Command 1 — Write the YAML file

Copy the whole block:

```bash
cat > /root/lab05-apps.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: ingress-lab
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
        - name: nginx
          image: nginx:stable-alpine
          ports:
            - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: web-svc
  namespace: ingress-lab
spec:
  type: ClusterIP
  selector:
    app: web
  ports:
    - port: 80
      targetPort: 80
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api
  namespace: ingress-lab
spec:
  replicas: 1
  selector:
    matchLabels:
      app: api
  template:
    metadata:
      labels:
        app: api
    spec:
      containers:
        - name: echo
          image: hashicorp/http-echo:1.0
          args: ["-listen=:5678", "-text=API healthy"]
          ports:
            - containerPort: 5678
---
apiVersion: v1
kind: Service
metadata:
  name: api-svc
  namespace: ingress-lab
spec:
  type: ClusterIP
  selector:
    app: api
  ports:
    - port: 80
      targetPort: 5678
EOF
```

**What happened?** We created a **file**, not Kubernetes resources yet. `cat >` writes text; `<<'EOF'` means save all text up to the final EOF literally.

**How to read the YAML:**
- `kind: Deployment` asks Kubernetes to maintain running Pods.
- `replicas` is the desired Pod count.
- Pod `labels` are name badges.
- A Service's `selector` finds the matching Pods.
- `port: 80` is what the client sees on the Service.
- `targetPort` is where the application actually listens: 80 for Nginx, **5678 for the API**.

Notice the API Service is port 80 even though its container listens on 5678. That is normal: the Service translates the destination port.

### Command 2 — Check the file

```bash
grep -E 'kind:|name:|targetPort:' /root/lab05-apps.yaml
```

**Expected:** Four objects: two Deployments and two Services, with target ports 80 and 5678.

Click Check.
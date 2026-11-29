## Step 3 of 12 — Write the Deployment before creating it

> **Where:** Build. Our namespace exists. **Goal:** Read YAML from top to bottom.

Copy this block:

~~~bash
cat > /root/web-deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
  namespace: network-lab
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
        - name: nginx
          image: nginx:stable-alpine
          ports:
            - containerPort: 80
EOF
cat /root/web-deployment.yaml
~~~

**What just happened:** cat with the here-document marker **EOF** wrote plain text into a file. There is **no Kubernetes application yet**—saving YAML on disk does not create anything in Kubernetes.

**Read the YAML:**
- **apiVersion/kind:** Which Kubernetes object is described? A Deployment.
- **metadata:** Its name and namespace.
- **replicas: 2:** Keep two matching Pods.
- **selector.matchLabels:** Which Pods does this Deployment own?
- **template.metadata.labels:** What labels will its newly created Pods receive? They must match the selector.
- **containers:** The program image, container name and port.

**Important distinction:** containerPort 80 documents the container's listening port; it does **not** create a stable Service address or public access.

**Expected evidence:** The file prints correctly, including the namespace and label.

Click Check.

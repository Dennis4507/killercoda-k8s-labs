## Step 3 of 12 — Write the two application Pods

> **Where we are:** Part 2 — Build.
>
> **What exists:** The `cross-node` namespace.
>
> **What we're doing:** Write YAML for a web server on `node01` and a test client on `controlplane`.

### Command — Write the file

```bash
cat > /root/lab06-pods.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: server
  namespace: cross-node
  labels:
    app: web-cross
spec:
  nodeSelector:
    kubernetes.io/hostname: node01
  containers:
    - name: nginx
      image: nginx:stable-alpine
      ports:
        - containerPort: 80
---
apiVersion: v1
kind: Pod
metadata:
  name: client
  namespace: cross-node
  labels:
    app: test-client
spec:
  nodeSelector:
    kubernetes.io/hostname: controlplane
  tolerations:
    - key: node-role.kubernetes.io/control-plane
      operator: Exists
      effect: NoSchedule
    - key: node-role.kubernetes.io/master
      operator: Exists
      effect: NoSchedule
  containers:
    - name: curl
      image: curlimages/curl:8.11.1
      command: ["sleep", "3600"]
EOF
cat /root/lab06-pods.yaml
```

**Nothing is running yet.** The `cat >` command only saves instructions as a file.

### Read the YAML, one item at a time

**Server Pod:** Runs Nginx listening on port 80. The label `app: web-cross` will be used later by our Service and NetworkPolicy. `nodeSelector` asks the Scheduler to place it on **node01**.

**Client Pod:** Runs `curl` and stays alive using `sleep 3600`. It is pinned to **controlplane**, and the two `tolerations` permit use of that Node despite common control-plane taints.

**Why not use two Pods on one Node?** Then the network request might stay within one machine. We want to see real cross-Node connectivity.

**One correction to remember:** `containerPort: 80` declares a port in the Pod specification; the Nginx process listening on 80 is what really makes it usable.

**What you now have:** Two Pod definitions, each choosing a different Node.

Click Check.
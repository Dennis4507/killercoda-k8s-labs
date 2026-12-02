## Step 7 of 12 — Add a stable address in front of the remote Pod

> **Where we are:** Part 4 — Service networking.
>
> **What already exists:** Client on controlplane, server on node01. Direct Pod-IP HTTP works.
>
> **What we're doing:** Create a Service so callers do not need to discover the server's changing Pod IP.

### Command 1: write the Service YAML

```bash
cat > /root/lab06-service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: cross-web
  namespace: cross-node
spec:
  type: ClusterIP
  selector:
    app: web-cross
  ports:
    - name: http
      port: 80
      targetPort: 80
EOF
```

**Read the YAML:**
- `kind: Service`: Create a stable virtual destination.
- `selector.app: web-cross`: Find the server Pod with this label.
- `port: 80`: The port that clients use on the Service.
- `targetPort: 80`: The port where Nginx really listens.
- `ClusterIP`: The Service will have a stable in-cluster IP until deleted.

### Command 2: create and inspect it

```bash
kubectl apply -f /root/lab06-service.yaml
kubectl get service cross-web -n cross-node -o wide
kubectl get endpointslices -n cross-node \
  -l kubernetes.io/service-name=cross-web -o wide
```

**What you should see:** A ClusterIP for `cross-web` and an EndpointSlice listing the remote server Pod IP and port 80.

**What EndpointSlices do:** They store available backend addresses. They do **not** themselves move packets or act as a proxy.

### Command 3: reach the remote server by Service name

```bash
kubectl exec -n cross-node client -- curl -fsS --max-time 8 http://cross-web
```

**Expected:** Nginx welcome HTML.

**What changed from Step 5?** The client no longer uses a Pod IP directly. DNS resolves `cross-web` to the Service ClusterIP, then Cilium's Service dataplane (or the cluster's configured kube-proxy) selects the backend Pod.

**Memory sentence:** Service = stable address; Pod IP = actual application endpoint; cross-Node networking carries the packet to the remote Pod.

Click Check.
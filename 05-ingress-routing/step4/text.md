## Step 4 of 12 — Start the two applications

> **Where we are:** Part 1 — Run what we built.
>
> **What exists:** A YAML file on disk.
>
> **Our job:** Send it to Kubernetes and verify the applications actually start.

```bash
kubectl apply -f /root/lab05-apps.yaml
kubectl rollout status deployment/web -n ingress-lab --timeout=180s
kubectl rollout status deployment/api -n ingress-lab --timeout=180s
kubectl get deployment,service,pods -n ingress-lab -o wide
```

**Explain each command:**
- `apply -f` sends the file to the API Server.
- `rollout status` waits for the Deployment's current revision to become available.
- `get deployment,service,pods` lists three different object types in one table. No spaces between object types!
- `-n ingress-lab` limits the result to this namespace.

**Who starts the Pods?** API Server stores the desired configuration → Deployment controller manages ReplicaSets → ReplicaSet controller creates Pods → Scheduler picks Nodes → kubelet asks the container runtime to start the images.

**Expected:** Web Deployment **2/2**, API **1/1**, and three Running Pods.

If anything stays Pending or an image will not download, run:

```bash
kubectl get pods -n ingress-lab
kubectl describe pod POD_NAME -n ingress-lab
```

Replace `POD_NAME` with the actual name printed by `get pods`. Look at **Events**.

Click Check.
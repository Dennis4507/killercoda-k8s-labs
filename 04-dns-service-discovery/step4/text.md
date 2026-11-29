## Step 4 of 12 — Turn the file into running Pods

> **Where:** Build. You wrote desired state; now tell Kubernetes about it.

~~~bash
kubectl apply -f /root/web-deployment.yaml
kubectl rollout status deployment/web-app -n network-lab --timeout=180s
kubectl get deployment,replicaset,pods -n network-lab -o wide
~~~

**What each command means:**
- **apply -f:** Send the YAML file to the Kubernetes API Server. It validates and stores the object.
- **rollout status:** Observe whether the Deployment has enough updated, available Pods. The command waits up to the specified timeout.
- **get deployment,replicaset,pods:** Display three different kinds of objects together. The Deployment manages the rollout; a ReplicaSet maintains the expected Pod count; Pods contain the running Nginx containers.

### Who did the work?

~~~text
Your kubectl -> API Server -> Deployment Controller -> ReplicaSet Controller
                                      |
                                      v
                           new unscheduled Pod objects
                                      |
                                      v
                     Scheduler chooses a Node for each Pod
                                      |
                                      v
                 Node kubelet asks containerd to start Nginx
~~~

The arrows represent Kubernetes objects being observed and reconciled through the API Server, **not direct commands from one controller to the next**.

**Expected evidence:** Deployment reports two desired and two available replicas; two Pods show Running and Ready. If not, use **kubectl describe pod POD -n network-lab** to read Events.

**Memory sentence:** Controller creates desired objects; Scheduler chooses a Node; kubelet and containerd start containers.

Click Check.

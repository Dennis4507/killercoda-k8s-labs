## Step 2 of 12 — Create your own work area

> **Where:** Build. Nodes exist, but our application does not. **Goal:** Learn why -n matters.

~~~bash
kubectl create namespace network-lab
kubectl get namespaces
kubectl get pods -n network-lab
~~~

**What each command does:**
1. **create namespace** asks the API Server to add a new grouping area named network-lab.
2. **get namespaces** displays available namespace objects.
3. **get pods -n network-lab** lists Pods *only* in that namespace. It should currently report none.

**Why namespacing matters:** Kubernetes can host many applications and teams. You should not scatter learning Pods in kube-system. The **-n** option is short for **--namespace**. If you forget it, your command may accidentally inspect the default namespace and mislead you into believing a Pod is missing.

**Expected evidence:** A namespace called network-lab exists.

**Memory sentence:** -n chooses where to look or make a change.

Click Check.

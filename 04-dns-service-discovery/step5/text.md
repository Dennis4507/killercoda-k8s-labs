## Step 5 of 12 — Find the labels the Service will use

> **Where:** Build. Two healthy Nginx Pods exist. **Goal:** Learn what labels really look like.

~~~bash
kubectl get pods -n network-lab --show-labels
kubectl get pods -n network-lab -l app=web-app -o wide
kubectl describe deployment web-app -n network-lab
~~~

**Command vocabulary:**
- **--show-labels:** Add the labels column. Think "show the employees' name badges."
- **-l app=web-app:** Filter objects using a label selector. This is a *kubectl search filter*. A Kubernetes Service uses a similarly shaped selector to identify its backends.
- **describe deployment:** Show a more complete explanation of one Deployment: desired replicas, Pod template, conditions and Events.

**Expected evidence:** Two Pods have app=web-app. This is the exact label our upcoming Service must match.

**Why not select by Pod name?** Pod names can change when Pods are replaced. Matching stable labels allows a Service to keep finding the replacement Pods.

**Memory sentence:** labels identify a group; selectors find that group.

Click Continue.

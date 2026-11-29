## Step 7 of 12 — Inspect the backend address book

> **Where:** Build. The Service exists. **Goal:** Separate Service IP, Pod IP and EndpointSlice.

~~~bash
kubectl get pods -n network-lab -o wide
kubectl get svc web-service -n network-lab -o wide
kubectl get endpointslices -n network-lab \
  -l kubernetes.io/service-name=web-service -o wide
kubectl describe svc web-service -n network-lab
~~~

**Compare the addresses:**
- **Pod IP:** belongs to a specific running Pod; replacement Pod usually gets a different one.
- **ClusterIP:** stable for the lifetime of the Service.
- **EndpointSlice:** records backend Pod addresses and readiness, and is maintained as Pods appear/disappear.

**What the Service actually does:** The Service selector matches Pods, EndpointSlices reflect the matching backends, and kube-proxy or an equivalent dataplane uses that information to direct a connection to a suitable Pod.

**Do not say:** "An EndpointSlice forwards the HTTP request." It is a data object, not a packet-moving program.

**Expected evidence:** The Service has backend addresses corresponding to the Nginx Pods.

Click Check.

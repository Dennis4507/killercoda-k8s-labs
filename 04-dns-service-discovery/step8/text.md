## Step 8 of 12 — Make a real request from inside Kubernetes

> **Where:** Build. Two Nginx Pods + one Service exist. **Goal:** Distinguish DNS lookup from the HTTP connection.

Start a small BusyBox toolbox:

~~~bash
kubectl run toolbox -n network-lab \
  --image=busybox:1.36 \
  --restart=Never --command -- sleep 3600
kubectl wait -n network-lab --for=condition=Ready pod/toolbox --timeout=150s
~~~

**kubectl run:** Creates a Pod directly for this diagnostic purpose. **--restart=Never** tells Kubernetes not to restart its completed/crashed main container automatically. **sleep 3600** keeps it alive for inspection. **kubectl wait** waits for the Pod readiness condition.

Now do **two separate tests**:

~~~bash
kubectl exec -n network-lab toolbox -- nslookup web-service
kubectl exec -n network-lab toolbox -- wget -qO- http://web-service
~~~

**Command vocabulary:**
- **exec:** Execute a command inside an existing running container.
- **--:** Everything after this is a command **inside** the container, not kubectl flags.
- **nslookup:** Ask DNS to resolve a name to an address.
- **wget -qO-:** Make an HTTP request and print the response body.

**Expected evidence:** nslookup returns the Service IP, and wget prints the Nginx welcome HTML.

### Trace the exact journey

~~~mermaid
flowchart TD
 T["toolbox Pod"] -->|"DNS query"| DNS["CoreDNS"]
 DNS -->|"Service ClusterIP answer"| T
 T -->|"HTTP request to ClusterIP:80"| SVC["Service virtual address"]
 SVC -->|"Linux routing rules installed by kube-proxy/equivalent"| POD["One Nginx Pod IP:80"]
 POD -->|"HTTP response"| T
~~~

**What each arrow means:** DNS answers only the *name lookup*. The HTTP packet is a different operation. The Service IP represents the destination, Node networking chooses a backend using Kubernetes' EndpointSlice data, and Nginx responds.

Click Check.

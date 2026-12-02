## Step 12 of 12 — Explain the full cross-Node path

> **Where we are:** Part 6 — Debrief.
>
> **What exists:** Two healthy Pods on different Nodes and a working Service. The temporary blocking policy has been removed.
>
> **What we're doing:** Connect all the commands into one architecture you can explain in an interview or production incident.

### The two request paths

**Path A — Direct Pod IP:**

```text
client Pod (controlplane)
 -> Pod interface / Cilium dataplane
 -> Node's Linux network
 -> physical or virtual Node-to-Node network
 -> remote Node's Cilium dataplane
 -> server Pod IP:80 (node01)
 -> Nginx HTTP response
```

**Path B — Through a Service:**

```text
client Pod (controlplane)
 -> CoreDNS resolves cross-web to ClusterIP
 -> Service translation / backend selection using Cilium or kube-proxy
 -> selected server Pod IP:80 (node01)
 -> cross-Node network path
 -> Nginx HTTP response
```

**Important:** Different Cilium configurations may perform native routing or encapsulation. The architecture diagram identifies the logical stages, not a claim that every packet passes through a specific userspace process or tunnel in all modes.

### Command recall: what to run and why

| Question | Command | Evidence |
|---|---|---|
| Which Nodes exist? | `kubectl get nodes -o wide` | Node names and IPs |
| Where are Pods placed? | `kubectl get pods -n cross-node -o wide` | Node and Pod IP |
| Why isn't a Pod scheduled? | `kubectl describe pod NAME -n cross-node` | Pending / scheduling Events |
| Which CNI is installed? | `kubectl get pods -n kube-system -o wide` | Cilium agents |
| Is the Service configured correctly? | `kubectl describe svc cross-web -n cross-node` | Selector, ports, endpoints |
| Which Pod IPs are backends? | `kubectl get endpointslices -n cross-node -o wide` | EndpointSlice addresses |
| Can the server Pod respond directly? | `kubectl exec -n cross-node client -- curl http://POD_IP` | Cross-Node Pod-IP access |
| Can the Service respond? | `kubectl exec -n cross-node client -- curl http://cross-web` | DNS + Service + Pod access |
| Is a policy blocking traffic? | `kubectl describe networkpolicy block-web -n cross-node` | Policy selector and allowed ingress |

### Three questions to answer yourself

1. Why does `curl http://POD_IP` not need CoreDNS or a Kubernetes Service?
2. What is the difference between a Node IP and a Pod IP?
3. Why can a Pod show **Running/Ready** while another Pod's HTTP request fails?

### Final proof

```bash
kubectl get pods,svc,networkpolicy -n cross-node
kubectl exec -n cross-node client -- curl -fsS --max-time 8 http://cross-web
```

**Expected:** Both Pods Running on different Nodes, Service exists, no restrictive `block-web` policy and Nginx welcome page returned.

Click Check to complete Lab 06.
# Lab 06 — Follow a Packet Between Two Different Kubernetes Nodes

**Prerequisites:** Labs 01–05.1 completed. You already understand Pods, Deployments, Services, DNS, EndpointSlices, Ingress and basic `kubectl` diagnostics.

In this lab we answer a more fundamental question:

> **When two Pods are running on different machines, how can one Pod talk to the other?**

## The office-building story

Imagine two office buildings:

- **Building A (controlplane Node):** A client Pod needs to request a web page.
- **Building B (node01 Node):** An Nginx server Pod provides that page.
- **The road between buildings:** The physical or virtual Node network.
- **The internal roads:** Pod network interfaces and routes managed by the CNI plugin, which here is **Cilium**.

If client and server are in separate buildings, their traffic cannot remain inside a single Linux host. It must travel across the underlying network, either through native routing or encapsulation, depending on how Cilium is configured.

## Picture of the complete route

```mermaid
flowchart TD
  A["Client Pod - controlplane Node"] -->|"HTTP to server Pod IP"| B["Pod-side interface / Cilium"]
  B -->|"Packet routed or encapsulated"| C["Underlying Node-to-Node network"]
  C -->|"Remote Node receives packet"| D["Cilium networking on node01"]
  D -->|"Deliver to server Pod IP:80"| E["Nginx server Pod"]
  E -->|"HTTP response"| A
```

**Read the arrows:** The client sends an HTTP request to the destination Pod IP. Cilium connects the Pod networking to the Node's Linux network. The request travels between the actual machines and reaches the target Pod. The reply returns along a network path.

**Don't confuse names:**
- **Node:** Linux host or VM running Pods.
- **Container:** Application process isolated inside a Pod.
- **Pod:** Owns an IP and network namespace shared by its containers.
- **CNI:** A standard way for Kubernetes runtimes/network implementations to configure Pod connectivity. This cluster uses Cilium.
- **eBPF:** Linux technology used by Cilium to process and observe traffic efficiently. It is not a separate container or a magic tunnel.
- **Service:** A stable virtual address for a set of Pods; it is optional for direct Pod-to-Pod requests.
- **NetworkPolicy:** A rule describing allowed network connections. Cilium can enforce it.

## Our 12-step journey

1. See which Nodes and Cilium agents exist.
2. Create a namespace and discover Node labels and taints.
3. Write YAML to put client and server on different Nodes.
4. Deploy and verify placement.
5. Request the server **directly by Pod IP**.
6. Compare Node IP, Pod IP and Cilium routing modes.
7. Add a Service and request by name.
8. Compare direct IP, Service and DNS diagnostics.
9. Deliberately block server ingress with NetworkPolicy.
10. Investigate the failed connection using evidence.
11. Repair the policy and verify connectivity.
12. Explain the entire network journey.

### Learning style

Every step includes **Where are we? What exists? What do we change? What does each command mean? What should we see? What happens next?**

**Sandbox note:** We use the two-node Killercoda Kubernetes image with Nodes commonly named `controlplane` and `node01`. Because we pin Pods to both Nodes, if your cluster uses different Node hostname labels, substitute those actual values in Step 3. This exercise runs only in the temporary sandbox and does not change paid cloud infrastructure.

**Security note:** We briefly create a deny-all ingress NetworkPolicy affecting only our server Pod, then remove it as part of the exercise. Production security policies should be changed carefully rather than simply deleted.

Begin Step 1.

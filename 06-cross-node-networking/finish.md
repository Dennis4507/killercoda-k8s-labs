# Lab 06 complete — You crossed the Node boundary!

You now have hands-on evidence of **two application Pods running on different Kubernetes Nodes and talking to each other**.

### What you actually proved

- **Scheduling/placement:** `nodeSelector`, taints and tolerations determine where our training Pods can be scheduled.
- **Addressing:** Nodes have addresses on the underlying host network; Pods have their own addresses on the Kubernetes Pod network.
- **CNI/Cilium:** The network implementation carries traffic from a Pod on one Node to a Pod on another Node.
- **Native vs overlay:** Cilium supports native routing or tunnel encapsulation; do not assume which mode was configured without inspecting it.
- **Direct Pod IP:** Client Pod → remote Pod IP works without DNS or a Service.
- **ClusterIP Service:** The same application is reachable through a stable Service name, with the backend Pod IP discovered through EndpointSlices.
- **Policy enforcement:** A server Pod can remain Running and Ready while a NetworkPolicy blocks its incoming connections.
- **Recovery:** Removing the deliberately introduced fault restored both direct Pod-IP and Service connectivity.

## Your five-part debrief

Before proceeding, answer briefly in your own words:

1. **Network path:** Where did the client and server Pods run, and how did the packet travel?
2. **Addresses:** What is the difference between Node IP, Pod IP and Service ClusterIP?
3. **Evidence:** Which commands proved the request was actually cross-Node?
4. **Fault:** Why did the NetworkPolicy break requests while Pods remained healthy?
5. **Fix:** What did you change, and how did you verify both request paths?

## What comes next?

**Lab 06.1** will be a preconfigured broken environment to test the same concepts independently. We will not ask you to discover a completely unfamiliar topic.

**Lab 07** will then investigate NetworkPolicies more deeply: ingress vs egress, labels, namespaces, default-deny policies, and explicitly allowing only the traffic an application requires.

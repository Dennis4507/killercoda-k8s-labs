## Step 9 of 12 — Fault A: the caller uses the wrong name

> **Where:** Break and investigate DNS. **Goal:** Prove a name-lookup error without damaging CoreDNS or the cluster.

Try an incorrect name:

~~~bash
kubectl exec -n network-lab toolbox -- nslookup web-servic
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-servic
~~~

These commands are **expected to fail**. There is no Service named web-servic (we omitted the final "e").

**What does this prove?** The client cannot resolve the name to the intended Service. It does **not** prove that Nginx crashed, that a Service selector is wrong, or that kube-proxy failed.

Now inspect the authoritative clue:

~~~bash
kubectl get services -n network-lab
kubectl get svc web-service -n network-lab
kubectl exec -n network-lab toolbox -- nslookup web-service
~~~

Notice that **web-service** exists and resolves, while **web-servic** does not. The error came from the address the client tried to use, not from broken DNS infrastructure.

**Important nuance:** If a valid existing Service name *also* fails to resolve, then investigate CoreDNS, the Pod's DNS configuration and network reachability to DNS. Don't start by restarting CoreDNS.

**Memory sentence:** DNS failure = cannot discover the address. Test a known-good name before blaming DNS server.

Click Continue.

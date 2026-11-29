# Lab 04 complete — you diagnosed the *network layer*, not just a symptom

You have now practiced the exact gaps identified in the Lab 1–3 review:

- You learned command grammar: **get** shows state; **describe** explains objects; **logs** reads application output; **exec** runs a command inside a container; **apply** creates or updates desired state; **rollout status** watches Deployment completion.
- You saw the difference between **Pod IP** (individual endpoint), **ClusterIP** (stable Service destination) and **EndpointSlice** (list of backends).
- You proved that **CoreDNS resolves the name**, while kube-proxy or an equivalent network implementation sets up forwarding and Linux moves packets.
- You broke DNS lookup by using a wrong hostname, then restored the correct name.
- You broke an HTTP connection by changing only Service **targetPort**, even while DNS and Pods stayed healthy.
- You repaired the real cause and verified the whole path.

## Remember the troubleshooting order

~~~text
Can the client resolve the name? (nslookup)
  -> Does a Service with that name exist? (kubectl get svc)
  -> Does the Service have backend addresses? (EndpointSlices)
  -> Are backend Pods Ready and listening on the target port?
  -> Can the client send HTTP? (wget/curl)
  -> If not, inspect Node/CNI networking and policies as necessary
~~~

**Next suggested lab:** Lab 05 — Ingress and external traffic. Build an Ingress rule, understand host/path matching, test an internal Service separately from the public entry, then break and repair a wrong route.

Keep your YAML and command notes in GitHub. Killercoda sessions are temporary, so do not store important source files only inside the playground.

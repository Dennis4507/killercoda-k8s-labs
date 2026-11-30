# Lab 05 complete — you understand the entrance to Kubernetes

You built and tested a real Kubernetes traffic path:

```text
HTTP client -> Traefik Service -> Traefik Pod (reverse proxy)
           -> Ingress Host rule -> backend ClusterIP Service
           -> ready backend Pod -> response
```

**What you can now explain:**

- A **Service** gives a stable internal destination to a changing set of Pod IPs.
- An **Ingress object** describes host/path rules but does not process traffic by itself.
- An **Ingress controller** such as Traefik reads those rules and actually proxies HTTP requests.
- A **Host header** lets one entry point send requests to different applications.
- A **NodePort** exposes the controller on a Node port where network access permits; on supported clouds a load balancer may provide a public address in front.
- **ClusterIP** is for in-cluster access; **NodePort**, LoadBalancer Services and provider-specific products offer other entry patterns.
- A **wrong Host** often causes no route match; a **wrong backend Service name** points the controller at a nonexistent destination.
- A correct repair changes the broken resource, not a healthy Deployment.

## What to remember when something fails

1. **Can the client reach the controller?** Check entry address, controller Service and Pods.
2. **Does the Host/path match an Ingress rule?** Describe the Ingress.
3. **Is the referenced backend Service real?** Get Services; compare its name and port.
4. **Does the Service discover healthy Pods?** Inspect Pod readiness, labels and EndpointSlices.
5. **Can you directly reach the backend?** Test with curl from the diagnostic Pod.
6. **Can the client reach the whole path now?** Repeat the exact original HTTP request.

## Next: Lab 05.1

After you have completed this guided lab, a separate **pre-broken assessment** will test the same concepts. You'll investigate independently, repair one issue and explain the evidence. We will not introduce unrelated knowledge in the assessment.

**Environment limitation:** This is a classroom installation in a short-lived Killercoda cluster; it is not a permanent public website.

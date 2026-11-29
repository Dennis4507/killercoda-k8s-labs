## Step 10 of 12 — Prove the baseline again

> **Where:** Restore the client's correct name. **Goal:** Verify each network layer before introducing another failure.

~~~bash
kubectl exec -n network-lab toolbox -- nslookup web-service
kubectl get svc web-service -n network-lab
kubectl get endpointslices -n network-lab \
  -l kubernetes.io/service-name=web-service
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service
~~~

Interpret the results in four separate sentences:

1. **DNS is healthy for this name:** It resolves to the Service ClusterIP.
2. **Service exists:** Kubernetes displays a valid Service object and port.
3. **Backend discovery works:** EndpointSlices show backend Pod addresses.
4. **HTTP works:** The web server returns content.

If any stage fails, investigate that layer before proceeding. The name-resolution exercise did not change the cluster, so a failure here may point to Pod readiness, image pull issues or something else in the playground.

**Memory sentence:** Test one layer at a time; compare a broken test with a healthy baseline.

Click Check.

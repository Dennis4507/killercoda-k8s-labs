# Incident 06.1 — The frontend cannot reach the backend

## Business symptom

Customers report that the travel frontend cannot fetch the safari API response.

Operations has already confirmed that **both Pods exist**, but no one knows why requests fail.

**Required outcome:** The `frontend-client` Pod must successfully request:

```text
http://safari-api.safari-net.svc.cluster.local
```

The backend should respond with its HTTP page.

## Investigation boundaries

- Both Pods are intended to run on different Nodes.
- The backend Service should remain in place.
- Keep the intended network restrictions; don't fix the outage by deleting all policies.
- Do not change Cilium or the core cluster configuration.
- You may use `kubectl get`, `describe`, `logs`, `exec`, `auth can-i`, `patch`, `edit` and `apply`.

## Start with observable evidence

You choose the commands. Identify whether the problem is:

- An unhealthy Pod or wrong listening port,
- Pod placement or broken direct Pod connectivity,
- DNS / Service selection / EndpointSlices,
- A network access rule,
- Or something else supported by the evidence.

**Reminder from Lab 06:** A Pod showing Ready does not prove that *another Pod* is permitted to reach it.

When you've fixed the issue, prove that:
1. The frontend client can reach the backend through the Service.
2. The frontend client can reach the backend directly by Pod IP.
3. The clients and backend remain on different Nodes.
4. Network restrictions haven't simply been removed.

### Final incident report

Before clicking **Check**, prepare four short statements:
- Symptom and command used.
- Evidence that ruled out the wrong layers.
- Root cause and minimal repair.
- Verification commands and outcome.

**Click Check** only when the connectivity is restored.
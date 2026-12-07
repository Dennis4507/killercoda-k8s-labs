# Lab 06.1 — Cross-Node Connectivity Incident

## Incident ticket: API backend unreachable

The fictional **Savanna Travel** platform has an internal API backend. Its client workload and backend run on **different Kubernetes Nodes**.

Today the client cannot fetch an HTTP page from the API, even though operations says the backend Pod is running.

### Your task

**Investigate and restore connectivity** without deleting the namespace, rebooting Nodes, reinstalling Cilium or unnecessarily removing security controls.

Treat this as a real operations incident:
1. **Symptoms:** What exactly fails?
2. **Evidence:** Which Kubernetes objects and network tests narrow down the cause?
3. **Root cause:** Identify the configuration that blocks the intended flow.
4. **Minimal fix:** Change the smallest appropriate resource.
5. **Verification:** Prove the connection now works and the relevant security controls remain in place.

### Environment

- Namespace: `safari-net`
- Client Pod: `frontend-client`
- Backend Pod: `fastapi-backend` (HTTP training stand-in)
- Backend Service: `safari-api`
- Two Kubernetes Nodes, using the same two-node Cilium-capable lab environment as Lab 06.

**Important:** The backend is an HTTP test container representing a FastAPI API so the assessment can focus exclusively on networking. It is not a full FastAPI deployment yet.

No repair commands or hidden misconfiguration are shown here. Use what you learned in Lab 06.

Proceed to the incident ticket.
## Incident response — One host works, the other does not

> **Where we are:** Your environment has been set up with the same components as Lab 05.
>
> **What already exists:** The `ingress-lab` namespace, a website, a small API, their Services, the Traefik controller, an Ingress and the `client` Pod.
>
> **What we need to achieve:** Requests addressed to **web.lab.test** and **api.lab.test** must both reach their intended application through Traefik.

### Your task

**Part A — Investigate:** Find why the website succeeds but the API route fails. The problem is intentionally limited to a concept from Lab 05. Separate DNS and controller reachability from HTTP Host matching, the Ingress backend Service and Pod health.

**Part B — Repair:** Change only the configuration required to fix the fault. Do not delete the namespace, rebuild the applications, or bypass Traefik.

**Part C — Verify:** Show that both the website and API return their expected content **through Traefik**, rather than only when called directly by Service name.

### What the operators know

- Expected website host: **web.lab.test**.
- Expected API host: **api.lab.test**.
- Internal entry point for tests: **http://traefik**.
- Client Pod: **client** in namespace **ingress-lab**.

You must choose the investigative commands yourself. This is the independent assessment following Lab 05, not another guided build exercise.

Click **Check** only when both applications respond through the reverse proxy. After passing, write a five-part debrief: **symptom → evidence → root cause → minimal fix → verification**.

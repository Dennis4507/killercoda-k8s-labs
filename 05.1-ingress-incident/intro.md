# Lab 05.1 — Independent Ingress Incident

You completed Lab 05. This scenario checks whether you can troubleshoot an Ingress controller and its routes without following a prepared sequence of solution commands.

## Incident report

> **Customer impact:** The API endpoint for `api.lab.test` is unavailable through the shared entry point. The website `web.lab.test` is reported to work normally.
>
> **Environment:** A Traefik Ingress controller, two Deployments, two ClusterIP Services and a diagnostic client Pod are automatically prepared in namespace `ingress-lab`.
>
> **Your assignment:** Find the broken layer, restore routing for **both** hosts, and verify recovery from inside the client Pod.

**Important:** The automatic background setup may need a little time to create the Pods. Before treating an error as the deliberate fault, verify that the application Pods are Ready.

There is no public DNS or paid cloud load balancer. All requests are tested by sending HTTP Host headers to Traefik, just as you did in Lab 05.

You will not receive a repair command. Use the evidence and commands you learned in the guided lab.

**Assessment standard:** Explain the symptom, gather evidence, identify the root cause, apply the smallest fix, and verify both host routes. The Check button tests the actual HTTP results.

Start your investigation.

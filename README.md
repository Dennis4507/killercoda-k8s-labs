# killercoda-k8s-labs

Hands-on Kubernetes failure labs for [Killercoda](https://killercoda.com). Each folder is one scenario: build something, break it, diagnose it from evidence, repair it.

| Lab | Topic |
|---|---|
| [01-deploy-connect-break](01-deploy-connect-break) | Deployment, Service, label-selector mismatch |
| [02-pods-wont-start](02-pods-wont-start) | `ImagePullBackOff` and `CrashLoopBackOff`: status, Events, logs, exit codes |
| [03-stuck-rolling-update](03-stuck-rolling-update) | `Pending` Pod and a deadlocked rolling update: CPU requests vs usage, `maxSurge`, right-sizing |
| [04-dns-service-discovery](04-dns-service-discovery) | Detailed kubectl commands, CoreDNS, ClusterIP, EndpointSlices, wrong Service names, targetPort failures and recovery |
| [04.1-service-outage](04.1-service-outage) | **Independent assessment:** preconfigured Kubernetes application with an intentional Service outage. Diagnose, repair and verify without a guided solution |
| [05-ingress-routing](05-ingress-routing) | **Guided Lab 05:** Ingress controller, Traefik reverse proxy, NodePort, Host-based routing and route repair |
| [06-cross-node-networking](06-cross-node-networking) | **Guided Lab 06:** Two Pods on different Nodes, Cilium datapath, direct Pod IP vs ClusterIP Service, NetworkPolicy failure and repair |

## Adding a lab

Each scenario folder holds `index.json`, `intro.md`, `stepN/text.md` with an optional `stepN/verify.sh`, and `finish.md`. Use `"imageid": "kubernetes-kubeadm-2nodes"` for a two-node cluster. A `verify.sh` passes when it exits 0.

## Connecting to Killercoda

Add this repo (branch `main`) on killercoda.com/creator/repository, add the shown Deploy Key under the GitHub repo's Settings > Deploy keys, and add the shown webhook under Settings > Webhooks.

### Lab 06.1 — Independent cross-node incident

[Open Lab 06.1: Safari API cross-node timeout](06.1-cross-node-incident) — Investigate a preconfigured two-node client-to-backend outage; preserve network restrictions and verify restoration.

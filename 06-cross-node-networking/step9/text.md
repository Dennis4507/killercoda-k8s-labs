## Step 9 of 12 — Break the network deliberately

> **Where we are:** Part 5 — Introduce a failure.
>
> **What already exists:** Two Pods on different Nodes, a healthy Service and successful HTTP requests.
>
> **What we're doing:** Block incoming connections to the server Pod without touching its Deployment, container or Service.

A **NetworkPolicy** is a Kubernetes object that describes which network connections are allowed to selected Pods. A compatible CNI such as Cilium enforces it.

### Command 1: save a deliberately restrictive policy

```bash
cat > /root/lab06-deny.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: block-web
  namespace: cross-node
spec:
  podSelector:
    matchLabels:
      app: web-cross
  policyTypes:
    - Ingress
  ingress: []
EOF
```

**Read it line by line:**
- `kind: NetworkPolicy`: A rule for Pod network access, not an Ingress HTTP reverse proxy.
- `podSelector.app: web-cross`: The policy selects **only the server Pod**.
- `policyTypes: Ingress`: Controls traffic *entering the selected Pod*. Here, “Ingress” means network direction, not the Kubernetes `kind: Ingress` from Lab 05.
- `ingress: []`: No incoming connections are allowed by this policy. Other applicable policies could add permissions; in this clean lab there are none.

### Command 2: apply the intentional fault

```bash
kubectl apply -f /root/lab06-deny.yaml
kubectl get networkpolicy -n cross-node
```

### Command 3: repeat the HTTP request

```bash
kubectl exec -n cross-node client -- \
  curl -v --connect-timeout 3 --max-time 7 http://cross-web
```

**Expected:** The request now fails or times out. The exact error depends on Cilium and the networking dataplane.

**What this means:** The Pods may still show Running/Ready. The Service may still list the server IP. Yet network traffic to the selected Pod is blocked by policy.

**Why this matters:** A networking incident is not always a broken route. Sometimes the network **deliberately refuses traffic** because of a security rule.

**Safety:** We are only changing a policy in the disposable `cross-node` namespace. We are not touching Cilium's kube-system agents.

Click Check after you have seen the failure.
# Lab 05 — Kubernetes Ingress, reverse proxies and load balancing

**Prerequisite:** Labs 01–04 completed; Lab 04.1 is recommended. You already understand Pods, Services, DNS, EndpointSlices, and basic troubleshooting.

This time we will learn how requests arrive at the **front door** of Kubernetes, rather than only how two Pods communicate inside the cluster.

## The office-building story

In Lab 04 you learned to call an office directly using its internal phone number (the Service ClusterIP). But now suppose the building has **two businesses**:

- **Website office:** Nginx, two Pods, called `web-svc` internally.
- **API office:** A small HTTP program, one Pod, called `api-svc` internally.

An outside visitor should not have to know the internal IPs of both offices. Instead they approach **one reception desk**—our **Ingress controller, Traefik**—and say which office they want.

- Say **web.lab.test**, and reception sends you to Nginx.
- Say **api.lab.test**, and reception sends you to the API.

The **Ingress resource** is the instruction sheet telling the receptionist which office handles which name. **Traefik** is the actual receptionist program; the sheet alone cannot speak to visitors.

## Our traffic picture

```mermaid
flowchart TD
 C["Client / HTTP request"] -->|"Node IP:30080 for external-style test; or traefik Service for internal test"| N["Traefik Service"]
 N -->|"Service port 80 to Traefik Pod port 8000"| T["Traefik Ingress controller Pod"]
 T -->|"Host: web.lab.test"| WS["web-svc ClusterIP"]
 T -->|"Host: api.lab.test"| AS["api-svc ClusterIP"]
 WS -->|"EndpointSlice / service dataplane"| WP["Nginx Pods :80"]
 AS -->|"EndpointSlice / service dataplane"| AP["API Pod :5678"]
 WP --> R["HTTP response"]
 AP --> R
```

**Read the arrows:** Every arrow labels *what happens next*. Traefik reads the **Host header**, chooses the **Service** named in the Ingress rule, then Kubernetes Service networking delivers the request to a healthy matching Pod. The API Service's port is 80, but the API application listens on 5678. They need not be the same.

**DNS vs routing:** Public DNS normally finds an externally reachable IP. Inside Kubernetes, CoreDNS resolves Service names. **Neither DNS server is the reverse proxy.** Traefik is the program that reads HTTP host/path rules and forwards requests.

**Cloud comparison:** In AWS EKS / Azure AKS / GCP GKE, a cloud load balancer may sit in front of Traefik. Our Killercoda cluster does **not** create a cloud provider load balancer or a public DNS record.

## What we will do

1. Examine the cluster.
2. Create a namespace.
3. Write Deployment/Service YAML for a website and API.
4. Start and confirm both applications.
5. Test internal Services directly.
6. Install a small Traefik Ingress controller.
7. Write two Ingress host rules.
8. Send requests through Traefik.
9. Follow the *external client* journey and connect it to cloud networking.
10. Diagnose a wrong Host header.
11. Break an Ingress backend.
12. Repair it and prove both applications work.

## How to learn

Every step answers: **Where are we? What exists? What do we change? What does each command mean? What should we see? What happens next?**

This lab uses temporary resources and a simple HTTP-only controller. **Do not treat the sample configuration as production hardened**: it has no TLS, authentication, rate limiting, external DNS, or high availability.

**Version note:** We use Traefik rather than the retired community ingress-nginx controller. The underlying Kubernetes Ingress and networking concepts are widely applicable.

When the terminal is ready, start Step 1.

# Lab 04 — Follow the request: kubectl, DNS, Services and EndpointSlices

**Where we are:** You completed three labs. You can deploy Pods, recognize failed image pulls and crashes, and understand why CPU requests can block a rolling update. This lab strengthens your two revision gaps: **remembering diagnostic commands** and **understanding how a Service request reaches a Pod**.

## The office-building story

Imagine that your friend wants to call the Nginx office. The office has a name, **web-service**. The phone book (CoreDNS) knows the office's fixed phone number (ClusterIP). The reception desk (Service rules) has an up-to-date list of working employees (EndpointSlices). Linux networking, configured by kube-proxy or its replacement, makes the call reach one employee (a Pod).

There are several different ways this can fail:

1. The caller gets the office **name** wrong. The phone book cannot find an address. **DNS failure**.
2. The caller finds the correct office, but the receptionist tries to reach employees at the **wrong desk/extension**. **Wrong Service targetPort**.
3. The receptionist has no matching employees because the Service's **selector** does not match the Pods' labels. **Empty backend list**. You already practiced this in Lab 01; here we will investigate the deeper DNS and port layers.

## Our goal

Build a real Deployment and ClusterIP Service, inspect the address and backend endpoints, verify DNS and HTTP separately, break one network detail at a time, diagnose the precise layer, and repair it.

~~~mermaid
flowchart TD
  A["Client Pod: wget http://web-service"] -->|"First: DNS lookup"| DNS["CoreDNS"]
  DNS -->|"Returns stable ClusterIP"| A
  A -->|"TCP connection to ClusterIP:80"| IP["Service virtual IP"]
  IP -->|"Linux forwarding rules from kube-proxy / equivalent"| EP["Ready Pod endpoint from EndpointSlice"]
  EP -->|"Pod IP:80"| POD["Nginx container"]
  POD -->|"HTTP response"| A
~~~

**Important:** An EndpointSlice is a list of discovered backend addresses and conditions; it **does not itself forward traffic**. kube-proxy normally sets up the forwarding rules; the Linux networking stack forwards packets. DNS returns the Service address; it does not carry the HTTP request.

## Lab shape

- **Build:** Steps 1–7.
- **Break DNS and diagnose:** Steps 8–9.
- **Break the Service port and repair:** Steps 10–12.

The same namespace and names are used throughout, so you can reason about them: namespace **network-lab**, Deployment **web-app**, Service **web-service**, diagnostic Pod **toolbox**.

## How to read each step

Every step tells you what exists, gives a command, says what it means, shows what successful output looks like, and asks you to confirm the evidence. The **Check** button, where present, tests the actual state. These scenarios use a disposable Killercoda Kubernetes environment; no cloud provider account or local VM is needed.

**Time and caution:** Work steadily within the session limit. If image pulls take time, inspect Events and wait for healthy Pods before continuing. **Do not delete or modify CoreDNS** to simulate a DNS problem; we can learn name-resolution failures safely without touching cluster services.

Start when the terminal is ready.

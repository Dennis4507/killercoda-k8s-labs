# Lab 06.1 — Incident resolved

You completed an **independent cross-Node connectivity investigation**.

The key professional habit is testing each network layer separately:

- **Workloads:** Are client and backend running and listening?
- **Placement:** Are they on different Nodes?
- **Pod network:** Can the client reach the backend Pod IP?
- **Service:** Does the Service select the backend and expose the correct port?
- **Policy:** Are the selected Pods permitted to communicate?
- **Proof:** Does HTTP respond after your minimal change, while security restrictions remain?

## Before going to Lab 07

Explain the incident in your own words using:
**Symptom → Evidence → Root cause → Minimal fix → Verification**.

We'll assess your reasoning before moving forward.

## The realistic application path

This lab uses a small client/backend stand-in so we can diagnose networking cleanly. The upcoming integration labs will connect a real React frontend, FastAPI replicas, PostgreSQL, Redis and Celery, across the Nodes available in the training environment. A three-worker architecture will require a lab environment that actually provides those Nodes.

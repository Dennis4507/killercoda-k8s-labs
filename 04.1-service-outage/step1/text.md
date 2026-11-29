## Incident response — Repair the broken application

> **Where we are:** The application and helper tools were prepared for you.
>
> **What exists:** A Kubernetes namespace called `network-lab`, Deployment `web-app`, Service `web-service`, and test Pod `toolbox`.
>
> **What you need to do:** Make an HTTP request from the toolbox Pod to `http://web-service` succeed.

### Your three objectives

**1. Investigate.** Collect evidence to identify the *specific* broken layer. Decide whether the failure involves DNS, Service selectors, endpoints, target ports or Pod health.

**2. Repair.** Change the smallest possible configuration item to restore the internal HTTP connection. Avoid recreating the entire namespace, Deployment or Service.

**3. Verify.** Prove the original customer request works again, and ensure the Deployment's two Nginx Pods are still available.

### Useful reminders — not a solution

- `kubectl get` shows objects and their current state.
- `kubectl describe` reveals how an object is configured and its Events.
- `kubectl exec` lets you run network tests *from inside* another Pod.
- The **Service name**, the **Service IP**, the **backend addresses**, and the **application listening port** are different things.

We deliberately don't give you a sequence of commands here: choosing the right checks is part of your assessment.

### How to submit

When you believe the application works, select **Check**. A passing check means the actual Service connection was restored, not merely that the Pods show Running.

Afterwards, explain in your own words: **what was broken, what evidence proved it, which command fixed it, and how you verified recovery.**

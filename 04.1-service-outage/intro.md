# Lab 04.1 — Independent Assessment

**Prerequisite:** You completed Lab 04 — Kubernetes DNS, Services and diagnostic commands.

**This lab is a test, not a lesson.** The Kubernetes cluster will automatically set up two Nginx application Pods, a Service and a helper Pod named `toolbox`. One networking configuration fault is already introduced before you start investigating.

## Incident report

> **Severity:** The web application is unavailable to internal callers.
>
> **Customer symptom:** Requests to `http://web-service` fail.
>
> **Your assignment:** Find the root cause, restore connectivity and demonstrate that the fix works. Do not delete the namespace or rebuild the application.

You have access to the Killercoda terminal. You may use any commands practiced in Lab 04. We will not tell you which component is faulty.

**Important:** If the scenario has only just opened, cluster startup may still be finishing. Don't diagnose a temporary image pull as the exercise fault: first check whether Pods have started.

**Assessment rules:** No solution commands are provided. The **Check** button tests real recovery. If you get stuck, bring your observations to ChatGPT; we will provide graded hints without revealing the answer immediately.

Choose **Start** and begin your investigation.

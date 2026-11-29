# Lab 04.1 passed — Service connectivity restored

The automated check confirmed:

- Two Nginx application replicas remain Ready.
- The Service is using the correct backend port.
- A real HTTP request from toolbox to `http://web-service` returns Nginx content.

## Your debrief

Before reviewing a solution, explain your own investigation:

1. **Symptom:** What exactly failed?
2. **Evidence:** What commands proved which layer was broken?
3. **Root cause:** Which configuration property was incorrect?
4. **Fix:** What did you change, and why was it safer than recreating everything?
5. **Verification:** How did you confirm the application was recovered?

The assessment is complete only when you can explain the evidence, not merely when the Check button succeeds.

If your reasoning was complete and your repair minimal, continue to Lab 05. If some concepts felt uncertain, use an additional Lab 04.2 reinforcement assessment before advancing.

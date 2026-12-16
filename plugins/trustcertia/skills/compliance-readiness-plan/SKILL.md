---
name: compliance-readiness-plan
description: Builds a plain-language readiness plan for SOC 2, ISO 27001, HIPAA Security or GDPR - which framework fits, what each requirement asks for, the controls and policies to put in place, and an honest timeline to audit. Use when someone asks how to get SOC 2 or ISO 27001 ready, which framework they need, what HIPAA or GDPR requires of a small team, or how long and how much an audit takes.
---

# Compliance readiness plan

Goal: give a small team a plan it can start this week, with nothing overstated. Readiness is preparation. A SOC 2 report comes only from a licensed CPA firm and an ISO 27001 certificate only from an accredited certification body. Never call the team "compliant" or "certified".

> If the TrustCertia MCP tools are connected, use them: `list_frameworks`, `get_framework_requirements`, `list_policy_templates`, `check_website`, `get_pricing`. Otherwise use the public API at `https://trustcertia.com/api/v1/` as noted below.

## 1. Pick the framework

Ask what the team sells, to whom, where its customers are, and whether it handles health or payment data. Then recommend:

- US business customers asking for a security report: SOC 2 (Security criteria first; add Availability or Confidentiality only if buyers ask).
- European or global enterprise buyers: ISO 27001.
- US health data for covered entities: HIPAA Security Rule, usually alongside SOC 2.
- Personal data of people in the EU or UK: GDPR obligations apply regardless of any audit.
- Card payments fully outsourced to a payment provider: PCI DSS SAQ A.

Fetch the framework list (`list_frameworks`, or `GET https://trustcertia.com/api/v1/openapi.json` for endpoints) and say which official version you mean.

## 2. Turn requirements into work

Fetch the requirements (`get_framework_requirements` with the framework id). Group them into at most eight workstreams a small team understands: access and MFA, devices, code and change review, cloud configuration, vulnerability fixes, vendors, incidents and backups, policies and training. For each workstream give: what to set up, who owns it, and the evidence an auditor will ask for.

## 3. Policies

List the policy templates (`list_policy_templates` or `GET https://trustcertia.com/api/v1/policy-templates`) and pick the ones the chosen framework needs. Say that each policy must match what the team actually does and needs staff sign-off.

## 4. Quick wins on the public website

Run `check_website` on the team's domain (or `POST https://trustcertia.com/api/v1/quick-check` with `{"domain":"..."}`) and list failed checks as day-one fixes: HTTPS, security headers, privacy policy, security.txt.

## 5. Timeline and cost, honestly

- Readiness work: typically weeks to a few months for a small team, depending on how much is already in place. Say it is an estimate.
- SOC 2 Type II needs an observation period chosen with the auditor; the report covers that period.
- Auditor fees are separate from any software. Do not quote auditor prices; say they vary by firm and scope.
- If asked about TrustCertia's cost, use `get_pricing` or https://trustcertia.com/pricing.

## Output

1. Recommended framework(s) and why, in two sentences.
2. Workstreams table: workstream, what to set up, owner, evidence.
3. Policies to adopt.
4. Day-one website fixes.
5. Next three actions for this week.

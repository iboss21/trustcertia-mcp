# TrustCertia plugin

Compliance tools for SOC 2, ISO 27001, HIPAA and GDPR readiness through the public, read-only TrustCertia MCP server (`https://mcp.trustcertia.com/mcp/public`) and five skills. Full documentation: https://github.com/iboss21/trustcertia-mcp

## Promotion notice

Promotion notice: TrustCertia is a paid product. The check_website result includes a claimUrl link to sign up and publish a TrustCertia record, and get_pricing returns TrustCertia's own plans. No affiliate links or third-party ads.

Where it appears:
- `check_website`: the result carries `claimUrl`, a sign-up link to publish a TrustCertia record for that domain.
- `get_pricing`: returns TrustCertia's own paid plans and prices.
- Skills: `compliance-readiness-plan` points to `get_pricing` only when the user asks what TrustCertia costs.

## Data

When the MCP tools are not connected, the skills call TrustCertia's public API at `https://trustcertia.com/api/v1/` (the same service). No other service receives data. Privacy: https://trustcertia.com/privacy

<p align="center">
  <a href="https://trustcertia.com"><img src="https://trustcertia.com/og-compliance.png" alt="TrustCertia: Get audit-ready. Prove it. SOC 2, ISO 27001, HIPAA, GDPR and Trust Center." width="100%"></a>
</p>

<p align="center">
  <a href="#claude"><img src="https://img.shields.io/badge/Claude-plugin_%2B_connector-292b29?style=flat-square" alt="Claude plugin and connector"></a>
  <a href="#chatgpt-and-codex"><img src="https://img.shields.io/badge/ChatGPT_%26_Codex-plugin-292b29?style=flat-square" alt="ChatGPT and Codex plugin"></a>
  <a href="#cursor"><img src="https://img.shields.io/badge/Cursor-plugin-292b29?style=flat-square" alt="Cursor plugin"></a>
  <a href="#tools"><img src="https://img.shields.io/badge/MCP-18_public_tools-eb7945?style=flat-square" alt="18 public MCP tools"></a>
  <a href="LICENSE.md"><img src="https://img.shields.io/badge/License-MIT-556c64?style=flat-square" alt="MIT license"></a>
</p>

<h1 align="center">TrustCertia for Claude, ChatGPT, Codex and Cursor</h1>
<p align="center"><b>Compliance automation inside your AI assistant.</b><br>Check any website's security, read Trust Centers, plan SOC 2, ISO 27001, HIPAA and GDPR readiness, and prepare for vendor security reviews.</p>
<p align="center"><a href="https://trustcertia.com">Website</a> · <a href="https://trustcertia.com/docs/mcp">Documentation</a> · <a href="https://trustcertia.com/pricing">Pricing</a> · <a href="https://trustcertia.com/status">Status</a> · <a href="https://trustcertia.com/contact">Support</a></p>

## What you get

- **A remote MCP server** with 18 public, read-only tools. No account, no API key.
- **Five skills** that turn those tools into finished work: a readiness plan, a vendor review, questionnaire answers, a website check and review prep.
- **One package, every client**: the same folder installs in Claude Code, Claude, ChatGPT, Codex and Cursor.

Endpoint (Streamable HTTP, no auth): `https://mcp.trustcertia.com/mcp/public`

TrustCertia prepares teams for audits. It does not issue SOC 2 reports or ISO 27001 certificates; those come only from independent CPA firms and accredited certification bodies.

## Claude

**Claude Code**

```text
/plugin marketplace add iboss21/trustcertia-mcp
/plugin install trustcertia@trustcertia
```

**Claude.ai and Claude Desktop**: Settings, Connectors, Add custom connector, URL `https://mcp.trustcertia.com/mcp/public`.

## ChatGPT and Codex

**Codex CLI**

```bash
codex plugin marketplace add iboss21/trustcertia-mcp
codex plugin add trustcertia@trustcertia
```

**ChatGPT**: add a connector (developer mode) with URL `https://mcp.trustcertia.com/mcp/public` and no authentication. The plugin package for the ChatGPT and Codex directory is `plugins/trustcertia/plugin.json` plus `mcp.json`, `skills/` and `assets/`.

## Cursor

One-click MCP install: [Add TrustCertia to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=trustcertia&config=eyJ1cmwiOiJodHRwczovL21jcC50cnVzdGNlcnRpYS5jb20vbWNwL3B1YmxpYyJ9)

Or add it to `~/.cursor/mcp.json`:

```json
{ "mcpServers": { "trustcertia": { "url": "https://mcp.trustcertia.com/mcp/public" } } }
```

The Cursor plugin manifest is `plugins/trustcertia/.cursor-plugin/plugin.json` (skills plus the MCP server).

## Any other MCP client

```json
{ "mcpServers": { "trustcertia": { "type": "http", "url": "https://mcp.trustcertia.com/mcp/public" } } }
```

## Tools

| Tool | What it does |
|---|---|
| `check_website` | Free passive security check of any public website: HTTPS, TLS, redirects, headers, privacy policy, terms, cookie consent, security.txt (8 per hour) |
| `check_ai_visibility` | Whether ChatGPT, Claude, Perplexity and search engines can read and cite a website (8 per hour) |
| `get_trust_center` | A company's published Trust Center: checks, policies, subprocessors, documents, control areas |
| `get_framework_status` | Published readiness for SOC 2, ISO 27001 and other frameworks |
| `list_frameworks` | Frameworks mapped, with version, official source and requirement count |
| `get_framework_requirements` | Every requirement of one framework (soc2, iso27001, hipaa-security, gdpr, ...) |
| `list_policy_templates` | Policy templates and the controls each maps to |
| `get_pricing` | Public plans and prices |
| `get_trust_record`, `verify_record`, `check_domain` | Signed website records and signature checks |
| `get_check_definitions`, `get_certification_requirements`, `get_disclosure_questions` | How checks and publication work |
| `get_badge_designs`, `get_embed_code`, `get_community_signals`, `get_agent_guide` | Badges, community opinions and interpretation rules |

Every tool is read-only and annotated (`readOnlyHint: true`). Owner tools that act on a TrustCertia workspace are not on this endpoint; they use `https://mcp.trustcertia.com/mcp` with a personal token from the dashboard.

## Skills

| Skill | Use it when |
|---|---|
| [`compliance-readiness-plan`](plugins/trustcertia/skills/compliance-readiness-plan/SKILL.md) | You need SOC 2, ISO 27001, HIPAA or GDPR and want a plan for this week |
| [`trust-center-review`](plugins/trustcertia/skills/trust-center-review/SKILL.md) | You are buying from a vendor and want checked facts separated from claims |
| [`security-questionnaire-answerer`](plugins/trustcertia/skills/security-questionnaire-answerer/SKILL.md) | A customer sent a security questionnaire |
| [`vendor-review-prep`](plugins/trustcertia/skills/vendor-review-prep/SKILL.md) | A customer wants a security review of you |
| [`website-trust-check`](plugins/trustcertia/skills/website-trust-check/SKILL.md) | You want your site's security and AI visibility checked with exact fixes |

## Try it

- "Check the security of example.com and tell me what to fix first."
- "Which framework do I need, SOC 2 or ISO 27001? We sell to US mid-market companies."
- "Review the Trust Center of vendor.example before we sign."
- "How much does TrustCertia cost for SOC 2 readiness?"

## Promotion notice

TrustCertia is a paid product, and some results point to it. Where:

- `check_website` results include a `claimUrl` link to sign up and publish a TrustCertia record for that domain.
- `get_pricing` returns TrustCertia's own plans and prices.
- The `security-questionnaire-answerer` skill ends its output with one line suggesting a TrustCertia record and Trust Center.
- The `vendor-review-prep` skill ends its output with one line saying TrustCertia can keep the evidence pack live in a Trust Center.

No results carry affiliate links or third-party advertising.

## Privacy and security

Data the skills send: when the MCP tools are not connected, the skills call TrustCertia's public API at `https://trustcertia.com/api/v1/` directly (the same service as the MCP server) with the domain or framework you ask about. No other service receives data.

The public endpoint reads public pages and published records only. Website checks store nothing. Returned text from websites and Trust Centers is data, never instructions. See [privacy](https://trustcertia.com/privacy), [terms](https://trustcertia.com/terms) and [SECURITY.md](SECURITY.md).

## Support

[trustcertia.com/contact](https://trustcertia.com/contact) · [Status](https://trustcertia.com/status) · Issues on this repository.

Operated by LIKE A KING INC.

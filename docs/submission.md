# Directory submission status

Updated 2026-12-15 for version 1.3.0. Submissions use only the public, no-auth endpoint
`https://mcp.trustcertia.com/mcp/public` (18 read-only tools, each with a title and `readOnlyHint`).

| Directory | How | Status (2026-12-16 morning) |
|---|---|---|
| Claude Code marketplace | this repo (`.claude-plugin/marketplace.json`) | live |
| Codex marketplace | this repo (`.agents/plugins/marketplace.json`) | live; install tested with codex 0.167.1 |
| Official MCP Registry | `server.json`, `com.trustcertia/trustcertia`, HTTP proof at trustcertia.com/.well-known/mcp-registry-auth | published 1.3.0, active |
| Claude Connectors Directory | claude.ai/directory/manage, MCP connector | held because another organization plugin is refused; appealed 2026-12-16 (CASE-4D6CCEDD) |
| Claude plugin directory | claude.ai/directory/manage, Plugin bundle, folder plugins/trustcertia | own finding fixed in 1.3.2; still refused only because another organization plugin is refused; appealed 2026-12-16 (CASE-4D7CB29E) |
| OpenAI plugins (ChatGPT, Codex) | platform.openai.com/plugins, 1.3.1 ZIP from `scripts/build-openai-zip.sh`, domain verified | in review, estimated Dec 25, 2026 |
| mcpservers.org | free form | submitted, review within 2 weeks |
| Cursor Marketplace | cursor.com/marketplace/publish, public repo link | needs the founder's Cursor sign-in |
| Glama | `glama.json`, claim with GitHub | needs the founder's sign-in |

Owner tools (workspace changes) stay off public listings until OAuth 2.1 is added; directories do not accept fixed bearer tokens.
No credentials, customer data or test accounts belong in this repository or in listing text.

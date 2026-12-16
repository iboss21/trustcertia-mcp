# Directory submission status

Updated 2026-12-15 for version 1.3.0. Submissions use only the public, no-auth endpoint
`https://mcp.trustcertia.com/mcp/public` (18 read-only tools, each with a title and `readOnlyHint`).

| Directory | How | Status |
|---|---|---|
| Claude Code marketplace | this repo (`.claude-plugin/marketplace.json`) | live on push |
| Codex marketplace | this repo (`.agents/plugins/marketplace.json`) | live on push |
| Official MCP Registry | `server.json`, `com.trustcertia/trustcertia`, HTTP proof at trustcertia.com/.well-known/mcp-registry-auth | see tracker |
| Claude Connectors Directory | claude.ai/directory/manage, MCP connector + Plugin bundle | founder account |
| OpenAI plugins (ChatGPT, Codex) | platform.openai.com/plugins, ZIP from `scripts/build-openai-zip.sh` | needs verified org and a demo video |
| Cursor Marketplace | cursor.com/marketplace/publish, public repo link | founder account |
| Glama | `glama.json`, claim with GitHub | founder sign-in |

Owner tools (workspace changes) stay off public listings until OAuth 2.1 is added; directories do not accept fixed bearer tokens.
No credentials, customer data or test accounts belong in this repository or in listing text.

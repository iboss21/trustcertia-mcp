# Changelog

## 1.3.0 (2026-12-15)
- Public, no-auth endpoint `https://mcp.trustcertia.com/mcp/public` with 18 read-only tools.
- New compliance tools: check_website, check_ai_visibility, get_trust_center, get_framework_status, list_frameworks, get_framework_requirements, list_policy_templates, get_pricing.
- One package for Claude Code, Claude, ChatGPT, Codex and Cursor (`.claude-plugin`, portable `plugin.json` + `mcp.json`, `.cursor-plugin`, `.agents/plugins`).
- New skills: compliance-readiness-plan, trust-center-review.
- License changed to MIT for this repository.
- Removed the `certify` command; publishing a record is done by the owner in the dashboard.

## 1.2.0
- Three free skills: security questionnaire answerer, website trust check, vendor review prep.

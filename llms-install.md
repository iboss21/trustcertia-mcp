# Install TrustCertia MCP

Remote server, Streamable HTTP, no authentication, no API key:

```json
{ "mcpServers": { "trustcertia": { "type": "streamable-http", "url": "https://mcp.trustcertia.com/mcp/public" } } }
```

Nothing to build or run locally. After adding it, call `list_frameworks` or `check_website` with `{"domain":"trustcertia.com"}` to confirm it works.

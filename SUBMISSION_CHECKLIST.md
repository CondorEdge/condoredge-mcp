# External MCP Registry Checklist (`com.condoredge/mcp` v1.4.1)

## Live Verification Endpoints
- `GET https://condoredge.com/.well-known/mcp-registry-auth`
- `GET https://condoredge.com/.well-known/glama.json`
- `GET https://condoredge.com/.well-known/mcp/server-card.json` (61 tools)
- `GET https://condoredge.com/api/canonical/index`
- `POST https://condoredge.com/api/mcp` (Streamable HTTP)

## Official MCP Registry (`registry.modelcontextprotocol.io`)
`com.condoredge/mcp` is active at `v1.4.0`. To publish `v1.4.1` using `server.json`:
```bash
mcp-publisher validate
mcp-publisher login http --domain=condoredge.com --private-key="<HEX_ED25519_PRIVATE_KEY>"
mcp-publisher publish
curl -s "https://registry.modelcontextprotocol.io/v0.1/servers?search=condoredge"
```

## Glama & Downstream Directories
- Glama Connector: `https://glama.ai/mcp/connectors/com.condoredge/mcp`
- Prediction-market venues listed: Polymarket, Polymarket US (CFTC-regulated), Hyperliquid, and Limitless.
- Docs & Support: `https://condoredge.com/mcp` · `https://condoredge.com/contact` · `support@condoredge.com`

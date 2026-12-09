# External MCP Registry Submission Checklist (`com.condoredge/mcp` v1.1.0)

**Isolation Guarantee:** This directory (`condoredge-mcp-public/`) is a standalone open companion bundle for `https://github.com/CondorEdge/condoredge-mcp`. NEVER push or link the private monorepo here.

---

## 1. Pre-Publish Live Endpoint Verification

Confirm all public discovery artifacts return `200 OK` and `45/45` tools carry complete `annotations`:

- `GET https://condoredge.com/.well-known/mcp-registry-auth` (`text/plain; charset=utf-8` — `v=MCPv1; k=ed25519; p=I4Cle4VJhgAtJ4HF0A86X0jwZq1nLQIDxkrvgpflFUs=`)
- `GET https://condoredge.com/.well-known/glama.json` (`application/json`)
- `GET https://condoredge.com/.well-known/mcp/server-card.json` (`application/json`, `tool_count: 45`)
- `GET https://condoredge.com/.well-known/mcp.json` == `GET https://condoredge.com/mcp.json`
- `GET https://condoredge.com/.well-known/oauth-protected-resource`
- `GET https://condoredge.com/api/canonical/index`
- `POST https://condoredge.com/api/mcp` (`initialize`, `ping`, `tools/list`, `resources/list`, `prompts/list`)

---

## 2. Push Companion Bundle to Public GitHub (`CondorEdge/condoredge-mcp`)

Run only after reviewing every file in this folder for zero secrets:

```bash
git init -b main
git remote add origin https://github.com/CondorEdge/condoredge-mcp.git
# Inspect git status & diff before pushing
git add LICENSE README.md Dockerfile glama.json server.json smithery.yaml
git commit -m "chore(mcp): publish v1.1.0 remote Streamable HTTP manifest, Glama/Smithery metadata & server card docs"
git push -u origin main --tags
```

---

## 3. Official MCP Registry (`registry.modelcontextprotocol.io`)

`com.condoredge/mcp` is already registered at `v1.0.0`. Increment cleanly to `v1.1.0` using the official `mcp-publisher` CLI:

```bash
# Install mcp-publisher (macOS Homebrew or official release)
brew install mcp-publisher || curl -fsSL https://github.com/modelcontextprotocol/registry/releases/latest/download/mcp-publisher_darwin_arm64.tar.gz | tar -xz -C /usr/local/bin

# Authenticate against https://condoredge.com/.well-known/mcp-registry-auth
# Use the Ed25519 private key paired with p=I4Cle4VJhgAtJ4HF0A86X0jwZq1nLQIDxkrvgpflFUs=
mcp-publisher login http --domain=condoredge.com --private-key="<HEX_ED25519_PRIVATE_KEY>"

# Publish v1.1.0
mcp-publisher publish
```

Verify publication:
```bash
curl -s "https://registry.modelcontextprotocol.io/v0.1/servers?search=condoredge"
```

---

## 4. Glama (`glama.ai/mcp`)
1. Open `https://glama.ai/mcp/connectors/com.condoredge/mcp` (or add `https://github.com/CondorEdge/condoredge-mcp` via **Submit Server**).
2. Glama auto-verifies `glama.json` in this repo (`maintainers: ["arashkamyab", "akamyab-prog"]`) and `https://condoredge.com/.well-known/glama.json`.
3. Trigger a fresh inspection in Glama so all `45/45` annotated tools and `< 300ms` responses are scored.

## 5. Smithery (`smithery.ai`)
1. Visit `https://smithery.ai/new` and connect `https://github.com/CondorEdge/condoredge-mcp` (reads `smithery.yaml` + `Dockerfile`).
2. Confirm remote URL `https://condoredge.com/api/mcp` and run Smithery live inspect (`tools/list` + `tools/call` preview).

## 6. Cursor Directory
1. Submit `https://github.com/CondorEdge/condoredge-mcp` and the live 1-click install URL on `https://condoredge.com/mcp`:
   - `cursor://anysphere.cursor-mcp/install?name=condoredge&config=eyJ1cmwiOiJodHRwczovL2NvbmRvcmVkZ2UuY29tL2FwaS9tY3AifQ%3D%3D`

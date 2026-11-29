# CondorEdge Financial Intelligence MCP Server

[![CondorEdge MCP connector](https://glama.ai/mcp/connectors/com.condoredge/mcp/badges/score.svg)](https://glama.ai/mcp/connectors/com.condoredge/mcp)
[![MCP Registry](https://img.shields.io/badge/MCP_Registry-com.condoredge%2Fmcp-38BDF8)](https://registry.modelcontextprotocol.io/v0.1/servers?search=condoredge)
[![License: MIT](https://img.shields.io/badge/License-MIT-FFB91B.svg)](./LICENSE)

Official remote **Model Context Protocol (MCP)** server for **[CondorEdge](https://condoredge.com?utm_source=github_mcp)** — institutional-grade macroeconomic intelligence, central bank OIS policy paths, multi-asset options volatility & dealer gamma (`GEX`, `Vanna`, `Charm`, `Pin Risk`), economic nowcast probability cliffs, and fee-adjusted Kalshi & Polymarket `+EV` prediction-market arbitrage.

- **Streamable HTTP Endpoint (`2026-07-28` & `2025-11-25`):** `https://condoredge.com/api/mcp`
- **1-Click OAuth 2.1 Connector Endpoint (PKCE + CIMD):** `https://condoredge.com/api/mcp/oauth`
- **SSE Fallback Endpoint:** `https://condoredge.com/mcp`
- **Well-Known Discovery Manifests:** [`/.well-known/mcp.json`](https://condoredge.com/.well-known/mcp.json) · [`/llms.txt`](https://condoredge.com/llms.txt) · [`/compare/best-financial-mcp-servers`](https://condoredge.com/compare/best-financial-mcp-servers)

---

## 1-Click Connect (Claude Web/Mobile & ChatGPT)

Add CondorEdge as a Custom Connector using the OAuth 2.1 endpoint:

```text
https://condoredge.com/api/mcp/oauth
```

Your client automatically discovers `/.well-known/oauth-protected-resource/api/mcp/oauth` and `/.well-known/oauth-authorization-server/api/mcp/oauth`, completes PKCE `S256` login, and mints a `ce_oat_*` Bearer token bound to your account tier.

---

## Cursor, Claude Desktop & Claude Code (`mcp.json`)

### Claude Code CLI

```bash
claude mcp add --transport http condoredge https://condoredge.com/api/mcp
```

### `mcp.json` (Zero-Key Demo or Personal Bearer Key)

```json
{
  "mcpServers": {
    "condoredge": {
      "url": "https://condoredge.com/api/mcp",
      "headers": {
        "Authorization": "Bearer ce_free_YOUR_KEY"
      }
    }
  }
}
```

> Remove the `"headers"` block to try up to **3 unauthenticated demo calls/day** per IP (`6/day` per `/24` subnet).

---

## 3-Tier Access & Quotas

| Tier | Auth | Daily Quota | Burst | What's Unlocked |
| :--- | :--- | :--- | :--- | :--- |
| **Anonymous Demo** | None | `3 calls/day` (`6/day` per `/24`) | `3/min` | Discovery + preview snapshots |
| **Free Key** | `ce_free_*` | `15 calls/day` | `3/min` | Expanded 3-meeting OIS curves & macro tools ([Get free key](https://condoredge.com/account?utm_source=github_mcp)) |
| **Pro / OAuth** | `ce_pro_*` / `ce_oat_*` | `50/day` trial → `500–1,000/day` paid | `20–60/min` | All 14 OIS meetings, 26+ fee-adjusted Kalshi/Polymarket `+EV` strikes (`US_REGULATED` & `GLOBAL`), SPX/BTC/Gold Dealer Gamma (`GEX`), 2nd-order `Vanna`/`Charm`/`Pin Risk`, custom strike pricers & webhooks ([Start 7-day free Pro trial](https://condoredge.com/pricing?utm_source=github_mcp)) |

---

## 44 Canonical Tools (9 Flagships + 35 Quantitative Terminals)

| Flagship Tool | Description |
| :--- | :--- |
| `prediction_markets_edges` | Live actionable fee-adjusted Kalshi & Polymarket `+EV` edges vs. CME FedWatch OIS, TIPS, Cleveland Fed nowcasts, and Cboe/Deribit vol surfaces (`US_REGULATED` / `GLOBAL` fee router, 1/4 Kelly sizing, `single_meeting_step` scope). |
| `central_bank_probabilities` | Live OIS/futures implied policy rate paths, next-meeting cut/hold/hike probabilities across 10 major central banks (`FED`, `ECB`, `BOE`, `BOC`, `BOJ`, `RBA`, `RBI`, `BCB`, `BANXICO`, `BOK`). |
| `options_vol_surface` | Live spot/forward vol surfaces, 25-delta skew, Zero-Gamma Flip, Dealer Gamma (`GEX`), 2nd-order `Vanna` & `Charm` dealer futures hedge flows, and `Pin Risk`. |
| `econ_nowcast_cliffs` | Posterior macroeconomic nowcast probability densities and agency rounding-interval cliff distributions. |
| `prediction_markets_track_record` | Forward-only SHA-256 pre-settlement signal snapshot ledger, CLV drift & Brier calibration. |
| `prediction_markets_conditional_matrix` | Cross-asset conditional macro what-if probability shifts and correlation-adjusted matrices. |
| `condor_dispatch_latest` | Latest published weekly Condor Dispatch cross-asset dossier (Pro full dossier / Free Setup #1 teaser). |
| `cb_nlp_statement_diff` | Live NLP hawkish/dovish stance scores and word-level statement diffs across `FED`, `ECB`, `BOE`, and `BOJ`. |
| `system_data_provenance` | Real-time upstream feed health, cache age, and SLA provenance audit across all live modules. |

Plus 35 canonical market-intelligence tools covering US & G10 sovereign yield curves, Fed liquidity conditions, CFTC COT positioning, corporate credit spread ladders, AI30 index, equity valuations, smart earnings, and Black-Scholes Greeks (all legacy v1 aliases remain backwards-compatible in `tools/call`).

---

## Reference Agent

See **[`CondorEdge/condoredge-arb-agent`](https://github.com/CondorEdge/condoredge-arb-agent)** for an open-source Python + MCP macro & prediction-market `+EV` maker-ticket scanner built on this server.

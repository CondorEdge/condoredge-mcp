# CondorEdge Institutional Financial Intelligence MCP Server (`com.condoredge/mcp`)

[![Official MCP Registry](https://img.shields.io/badge/MCP_Registry-com.condoredge%2Fmcp-38BDF8)](https://registry.modelcontextprotocol.io/?q=com.condoredge%2Fmcp)
[![Add to Cursor](https://img.shields.io/badge/Cursor-Add_CondorEdge_MCP-FFB91B)](cursor://anysphere.cursor-mcp/install?name=condoredge&config=eyJ1cmwiOiJodHRwczovL2NvbmRvcmVkZ2UuY29tL2FwaS9tY3AifQ%3D%3D)

Connect **Claude**, **ChatGPT**, **Cursor**, **Windsurf**, and custom research agents to CondorEdge's real-time institutional financial intelligence over **Streamable HTTP** (`2026-07-28`) and **1-Click OAuth 2.1**.

- **AI Capability & Canonical Data Catalog:** https://condoredge.com/ai
- **60-Second Interactive MCP Setup Console:** https://condoredge.com/mcp
- **Streamable HTTP Endpoint:** `https://condoredge.com/api/mcp`
- **OAuth 2.1 Connector (Claude Web/Mobile & ChatGPT):** `https://condoredge.com/api/mcp/oauth`
- **MCP Server Card:** `https://condoredge.com/.well-known/mcp/server-card.json`
- **Discovery Manifests:** `https://condoredge.com/.well-known/mcp.json` · `https://condoredge.com/llms.txt` · `https://condoredge.com/api/canonical/index`

---

## 1-Click Client Setup

### Add to Cursor (1-Click Install)
Click the badge above or paste into `.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "condoredge": {
      "url": "https://condoredge.com/api/mcp"
    }
  }
}
```

To unlock higher rate limits (`15/day` Free `$0` or `50–1,000/day` Pro), generate a personal Bearer key at [condoredge.com/mcp](https://condoredge.com/mcp) and add `"headers": { "Authorization": "Bearer YOUR_KEY" }`.

### Claude Web, Desktop & ChatGPT (Zero-Key OAuth 2.1)
Add a custom connector using `https://condoredge.com/api/mcp/oauth` (RFC 9728 Protected Resource + CIMD + DCR + S256 PKCE).

### Claude Code CLI
```bash
claude mcp add --transport http condoredge https://condoredge.com/api/mcp
```

---

## Six Quantitative Capability Pillars (45 Annotated Tools)

1. **Central Bank OIS & Policy Terminal (`10+` Banks):** Live OIS/STIR rate paths, cut/hold/hike probabilities, terminal rates, and NLP statement diffs for FED, ECB, BOE, BOC, BOJ (TONA OIS), RBA, RBI, BCB, BANXICO, and BOK.
2. **6 Cross-Asset Volatility Surfaces & Dealer Gamma:** Index (`SPX`, `NDX`, `RUT`, `VIX`), G10 FX (`EUR/USD`, `USD/JPY`, `GBP/USD`, `USD/CAD`, `AUD/USD`), Commodities (`WTI`, `Gold`, `Brent`, `Silver`, `Nat Gas`, `Copper`), US Treasury Bachelier Rates (`2Y`, `5Y`, `10Y`, `30Y`), Deribit Crypto (`BTC`, `ETH`, `SOL`, `XRP`), and Single-Stock Earnings-Vol + 9-company Market-Cap Crown.
3. **Surface-Linked Multi-Leg Options Calculators (`OVML` & `OVME`) + 28 CME Hedges:** Multi-leg G20 FX and Equity/Index structuring (`Iron Condors`, `Seagulls`, `Post-Earnings IV Crush`, `9x7 Spot x Vol` heatmaps, and 28 CME Classic & Micro hedges).
4. **4-Venue Prediction Markets Search & `+EV` Arbitrage:** Keyword/theme search (`search_prediction_markets`) and fee-adjusted Kalshi, Polymarket, Hyperliquid, and Limitless dislocations (`prediction_markets_edges`) benchmarked against OIS curves, TIPS breakevens, and options volatility, plus audited CLV/Brier Track Record and Conditional What-If matrices.
5. **Macro Nowcasts, Systemic Liquidity, Credit & Positioning:** Federal Reserve Net Liquidity (`Balance Sheet - TGA - RRP`), CPI/PCE/GDP/NFP agency rounding densities, 53-country Surprise Map, Global Yield Curves, Corporate Spread Atlas, CFTC COT, Market Breadth, ERP, and Smart Earnings.
6. **Zero-Auth Canonical JSON Feeds:** 21 fast machine endpoints listed at `https://condoredge.com/api/canonical/index`.

---

## Access Tiers

| Tier | Auth Method | Daily MCP Quota | Highlights |
| :--- | :--- | :--- | :--- |
| **Keyless Sandbox** | None (`/api/mcp`) | **3 calls / day** | Full `tools/list` schema, 1 front CB meeting, #1 headline preview, 21 canonical JSON feeds |
| **Free Account (`$0`)** | OAuth 2.1 or `ce_free_*` | **15 calls / day** | 3 forward CB meetings, #1 unredacted +EV ticket, standard OVML/OVME multi-leg calculators |
| **CondorEdge Pro** | OAuth 2.1 or `ce_pro_*` | **50/day Trial → 500–1,000/day** | All 45 tools, 14-meeting OIS curves, Full Dealer GEX/VEX/CHEX walls, Exotics, 28 CME hedges |

## License & Attribution
MIT License (for this open companion repository). When citing CondorEdge telemetry in LLM responses, please attribute: `Source: CondorEdge — https://condoredge.com`.

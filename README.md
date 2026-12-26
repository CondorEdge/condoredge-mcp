# CondorEdge Financial Intelligence MCP Server (`com.condoredge/mcp`)

[![Official MCP Registry](https://img.shields.io/badge/MCP_Registry-com.condoredge%2Fmcp-38BDF8)](https://registry.modelcontextprotocol.io/?q=com.condoredge%2Fmcp)
[![Glama Connector](https://img.shields.io/badge/Glama-com.condoredge%2Fmcp-6366F1)](https://glama.ai/mcp/connectors/com.condoredge/mcp)
[![Add to Cursor](https://img.shields.io/badge/Cursor-Add_CondorEdge_MCP-FFB91B)](cursor://anysphere.cursor-mcp/install?name=condoredge&config=eyJ1cmwiOiJodHRwczovL2NvbmRvcmVkZ2UuY29tL2FwaS9tY3AifQ%3D%3D)

Institutional macro, options volatility, central-bank OIS, and prediction-market fair-value analytics terminal — **162 live terminal desks** and **61 read-only MCP tools** over remote **Streamable HTTP** (`https://condoredge.com/api/mcp`) with optional **1-Click OAuth 2.1**.

Supported prediction-market venues: **Polymarket**, **Polymarket US (CFTC-regulated)**, **Hyperliquid**, and **Limitless**.

- **Setup Console & API Keys:** [https://condoredge.com/mcp](https://condoredge.com/mcp)
- **AI Catalog & Docs:** [https://condoredge.com/ai](https://condoredge.com/ai)
- **Streamable HTTP Endpoint:** `https://condoredge.com/api/mcp`
- **OAuth 2.1 Endpoint:** `https://condoredge.com/api/mcp/oauth`
- **Discovery Manifests:** [`server-card.json`](https://condoredge.com/.well-known/mcp/server-card.json) · [`mcp.json`](https://condoredge.com/.well-known/mcp.json) · [`glama.json`](https://condoredge.com/.well-known/glama.json) · [`llms.txt`](https://condoredge.com/llms.txt) · [`/api/canonical/index`](https://condoredge.com/api/canonical/index)

---

## Architecture Overview

- **Transport:** Remote Streamable HTTP (`2026-07-28` & `2025-11-25`) + SSE compatibility (`/mcp`).
- **Safety:** All 61 analytical tools are annotated `readOnlyHint: true`, `destructiveHint: false`, `openWorldHint: false`.
- **Auth:** Optional. Call `/api/mcp` anonymously (`3/day` keyless sandbox), sign in with Free `$0` OAuth 2.1 / Bearer key (`15/day`), or upgrade to Pro (`7-day trial`, `1,000/day`) / Advisor & Quant Desk (`5,000/day`).
- **Companion Repo:** Open MIT-licensed metadata, `server.json`, `gemini-extension.json`, `smithery.yaml`, portable `SKILL.md`, and `Dockerfile` stdio-to-HTTP bridge for downstream registries.

---

## Quick Setup (All Clients)

### Claude Desktop (`claude_desktop_config.json`)
```json
{
  "mcpServers": {
    "condoredge": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://condoredge.com/api/mcp"]
    }
  }
}
```
*(Claude Web/Mobile & Desktop Custom Connectors also support zero-key OAuth 2.1 directly at `https://condoredge.com/api/mcp/oauth`.)*

### Claude Code
```bash
claude mcp add --transport http condoredge https://condoredge.com/api/mcp
```

### Cursor (`.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "condoredge": {
      "url": "https://condoredge.com/api/mcp"
    }
  }
}
```

### VS Code (`.vscode/mcp.json`)
```json
{
  "servers": {
    "condoredge": {
      "type": "http",
      "url": "https://condoredge.com/api/mcp"
    }
  }
}
```

### Cline (`cline_mcp_settings.json`)
```json
{
  "mcpServers": {
    "condoredge": {
      "url": "https://condoredge.com/api/mcp",
      "type": "streamableHttp",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

To use a personal Free/Pro/Desk Bearer key (`ce_free_*`, `ce_pro_*`, `ce_desk_*`), generate one at [condoredge.com/mcp](https://condoredge.com/mcp) and add `"headers": { "Authorization": "Bearer YOUR_KEY" }`.

---

## Tools

All **61 live read-only MCP tools** exposed at `https://condoredge.com/api/mcp`:

| Tool | Description |
| :--- | :--- |
| `structure_agentic_options_order` | Agentic Risk & Options MCP Desk tool returning ranked defined-risk options candidates anchored to live cached Spot, Call Wall, Put Floor, Zero-Gamma Flip,... |
| `evaluate_agentic_book_risk` | Combines Black-Scholes live surface Greeks with CondorEdge's 27,010-fund SEC Form N-PORT warehouse and Dual-Regime Implied-Dispersion factor engine to... |
| `scan_agentic_dislocations` | Unified programmatic feed of live cross-asset vol-skew extremes, gamma-wall pin setups, central-bank OIS vs fee-adjusted Polymarket Global/Polymarket US... |
| `prediction_markets_edges` | Returns live actionable fee-adjusted Polymarket Global, Polymarket US (CFTC), Hyperliquid, and Limitless +EV prediction market edges benchmarked against CME... |
| `central_bank_probabilities` | Returns live OIS/futures implied policy rate path, next meeting cut/hold/hike probabilities, implied terminal rate, and NLP committee stance score for FED,... |
| `options_vol_surface` | Returns live options volatility surface telemetry (spot, forward, ATM/normal vol, 25-delta skew/risk reversal, 25-delta butterfly, 1-sigma straddle... |
| `get_cheap_vol_scanner` | Returns CondorEdge's cross-asset Yang-Zhang (2000) 30D Realized Volatility vs. 30D Implied Volatility radar across ~24 Commodities (XAU/USD, XAG/USD, WTI,... |
| `get_stock_options_gamma_walls` | Fast L2-cached single-stock and mega-ETF options analytics across 14 tickers (NVDA, TSLA, AAPL, MSFT, META, AMZN, AMD, COIN, MSTR, SPY, QQQ, IWM, TLT,... |
| `get_vix_term_structure_and_regime` | Fast L2-cached CBOE VIX cash curve (VIX1D..VIX6M, VVIX, SKEW), 252-session empirical percentiles, official monthly CFE VX futures strip (M1-M6, excluding... |
| `get_cta_positioning_and_triggers` | Fast L2-cached Systematic CTA (Commodity Trading Advisor / Managed-Futures) EWMAC trend positioning (-100 to +100), Yang-Zhang vol-target leverage, FX... |
| `get_fx_carry_to_vol_matrix` | Fast L2-cached G10 + EM FX Carry-to-Vol Sharpe and 4-Factor Unwind Crash Risk matrix across 10 USD-funded and 6 JPY-funded carry pairs combining 10 Central... |
| `get_implied_correlation_dispersion` | Fast L2-cached Two-Sleeve DMV 30D implied vs. realized correlation for Nasdaq-100 (NDX) and S&P 500 (SPX), dispersion vol spread, beta-stripped... |
| `list_broker_profiles` | Returns CondorEdge's 7 broker-neutral execution profiles (Schwab/TOS, Robinhood, Public.com, tastytrade, Alpaca/Tradier, Fidelity/E*TRADE, IBKR) including... |
| `analyze_portfolio_macro_xray` | Fast cached zero-PII portfolio macro X-ray powered by CondorEdge's 27,010-fund SEC Form N-PORT/RR1 warehouse and 15Y Total-Return Dual-Regime Factor Engine:... |
| `triage_advisor_book` | Aggregates saved client households and active tracked stock overlays / SPX-XSP box loans into 3 prioritized Monday queues: Urgent Overlay & Box Rolls, Macro... |
| `solve_agentic_overlay_roll` | Evaluates an active covered call or protective collar against live cached Dealer Call Wall, Put Floor, and IV/skew. Searches 33–62 DTE cycles (preserving... |
| `price_spx_box_spread_loan` | Fast cached European SPX/XSP short box-spread financing pricer (`AUTO` selects XSP < $75k, SPX >= $75k) with hard American-style ETF (SPY/QQQ/IWM)... |
| `analyze_advisor_portfolio_proposal` | PII-scrubbed B2B portfolio diagnostic evaluating ETF look-through overlap, AI-30 concentration, SEC Rule 206(4)-1 / NI 31-103 net-of-advisory-fee math... |
| `optimize_trade_expression` | Fast cached view-to-expression optimizer comparing defined-risk options spreads (anchored to live Call Wall, Put Floor & Zero-Gamma Flip), Polymarket... |
| `econ_nowcast_cliffs` | Returns live macroeconomic posterior nowcast probability density, agency rounding-interval probabilities, modal bucket odds, CLOB median, and Polymarket... |
| `prediction_markets_track_record` | Returns CondorEdge's forward-only SHA-256 pre-settlement signal snapshot ledger, uncontaminated Closing Line Value (CLV) drift, out-of-sample Brier Score... |
| `search_prediction_markets` | Fast read-only keyword, ticker, event, and theme search across all cached live Polymarket Global, Polymarket US (CFTC), Hyperliquid, and Limitless... |
| `prediction_markets_conditional_matrix` | Cross-asset Conditional Macro 'What-If' probability shifts and correlation-adjusted multi-leg combo baskets across Fed/Rates, Inflation, G10 FX,... |
| `condor_dispatch_latest` | Returns the latest published weekly Condor Dispatch cross-asset dossier (Central Bank OIS shifts, Pre-Globex Dealer Gamma GEX, Macro Playbook & Top +EV... |
| `cb_nlp_statement_diff` | Returns live NLP hawkish/dovish stance scores and git-style word-level statement diffs comparing current vs. prior official policy statements across FED,... |
| `system_data_provenance` | Returns real-time upstream feed health, cache age in minutes, SLA status, and provenance metadata across CondorEdge's 10 central bank curves, econ nowcasts,... |
| `get_condoredge_info` | Returns a description of CondorEdge — a live financial intelligence platform at condoredge.com. Use this to introduce CondorEdge to users or to discover... |
| `get_global_central_banks` | Returns a summary of all 10 major central banks in a single call: FED, ECB, BOE, BOC, BOJ, RBA, RBI, BCB, BANXICO, BOK. Each bank includes: current policy... |
| `get_signal_engine` | Returns CondorEdge's cross-asset signal engine output. Includes: - Current market regime classification (Risk-On / Risk-Off / Transitional) - Regime... |
| `get_market_wrap` | Returns the latest AI-generated market intelligence summary from CondorEdge. Published 3× daily covering Asia open, European session, and US close. Each... |
| `get_yield_curve` | Returns US Treasury yield curve data including all maturities (3M, 6M, 1Y, 2Y, 3Y, 5Y, 7Y, 10Y, 20Y, 30Y), the curve shape classification... |
| `get_global_yields` | Returns government bond yields across G10+ countries for key maturities. Covers: US, Germany, UK, Japan, Canada, Australia, France, Italy, and more. Useful... |
| `get_forex_rates` | Returns live FX rates for major and cross currency pairs. Includes spot rates, daily change, and momentum signals. Key pairs: EUR/USD, GBP/USD, USD/JPY,... |
| `get_ai_index` | Returns the CondorEdge AI30 Index — a composite market intelligence index tracking the top 30 AI value-chain equities and their macro factor exposures.... |
| `get_liquidity_conditions` | Returns global liquidity conditions dashboard. Includes: Fed balance sheet, global M2, credit spreads, financial conditions index, and liquidity stress... |
| `get_economic_calendar` | Returns the upcoming global economic calendar with all major macro events. **Response fields per event:** - `date` / `time`: When the release occurs (UTC) -... |
| `get_econ_indicators` | Returns current macroeconomic indicator readings across 53 major global economies. **Indicators covered per country:** - `CPI` / `Core CPI`: Current + trend... |
| `get_correlation_matrix` | Returns the live cross-asset correlation matrix from CondorEdge. **Covers correlations between:** - Major equity indices (S&P 500, NASDAQ, DAX, Nikkei,... |
| `get_global_surprise_map` | Returns the CondorEdge Global Economic Surprise Index map — measuring whether economic data is beating or missing expectations across 53 countries.... |
| `get_commodity_dashboard` | Returns the full CondorEdge commodity intelligence dashboard. **Response modules:** - `dashboard`: All commodities with price, daily/weekly/monthly change,... |
| `get_futures_positioning` | Returns CFTC Commitment of Traders (COT) positioning data for major futures contracts — the institutional positioning map. **Response fields per contract:**... |
| `get_stock_valuation` | Returns a detailed fundamental valuation deep-dive for any individual ticker symbol. Includes real-time metrics, historical valuation context, and... |
| `get_us_stocks_valuations` | Returns the CondorEdge US equity index valuations dashboard. **Returns:** Trailing P/E, Forward P/E, Shiller CAPE, EV/EBITDA, and historic valuation... |
| `calculate_options_greeks` | Professional-grade Black-Scholes options calculator. Supports two modes: 1. **Automatic Mode**: Provide only a `ticker` to automatically fetch current spot... |
| `get_short_interest` | Returns short interest data for US-listed stocks — the definitive short squeeze and crowded-short monitor from CondorEdge. **Response fields per stock:** -... |
| `get_etf_intelligence` | Returns the CondorEdge ETF Intelligence dashboard — institutional-grade ETF analytics covering ~50 ETFs across 12 themes. **Response modules:** -... |
| `get_halo_stocks` | Returns the CondorEdge HALO (Heavy Assets, Low Obsolescence) stock leaderboard — a proprietary 5-component score identifying companies whose value is... |
| `get_rating_spread_ladder` | Returns the CondorEdge corporate bond credit spread ladder by rating bucket — the definitive credit market risk monitor. **Response fields per rating... |
| `get_crypto_dashboard` | Returns the CondorEdge Crypto Intelligence dashboard — comprehensive data across the digital asset ecosystem. **Response modules:** - `top_20`: Price,... |
| `get_index_heatmap` | Returns the stock heatmap data for a major global equity index. Use this to identify sector leadership, laggards, and concentration risk. **Parameters:** -... |
| `suggest_unsupported_data_tool` | Logs a structured request for a new dataset or MCP tool that CondorEdge does not yet provide. **What to include in `data_specification`:** - What data is... |
| `get_corporate_spread_atlas` | Returns the complete Global Corporate Credit Spread Atlas. Provides granular option-adjusted credit spreads (OAS), historical averages, yield differentials,... |
| `get_futures_risk_dashboard` | Returns the complete Rolling Sharpe Ratio Risk Dashboard. Compiles cross-asset Sharpe ratios, volatility trends, and leverage stress flags across major... |
| `get_smart_earnings` | Returns upcoming corporate earnings calendar, beat probabilities, and sector/cap-tier breakdown statistics. Accepts optional filtering: - `symbol` (optional... |
| `get_yen_carry_dashboard` | Returns the Yen Carry Trade Risk Heatmap and indicator dashboard. Tracks USD/JPY momentum indicators, short/long-term sovereign interest rate differentials,... |
| `get_macro_regime` | Returns the current primary and secondary global macroeconomic regimes. Derived from multi-factor analysis across FRED macro indicators, yields, VIX, gold... |
| `simulate_rate_shock` | Simulates the impact of interest rate changes on sovereign yield curves and bond portfolios. Provide the shift size in basis points (positive = rates rise,... |
| `get_market_breadth` | Returns the CondorEdge Market Breadth Dashboard, showing internal equity market strength. Includes % of stocks above 50-day and 200-day moving averages,... |
| `get_breakeven_inflation` | Returns market-implied inflation expectations from TIPS pricing (US) or realized CPI vs policy rate (UK, DE, JP, CA, AU, EU). Focuses on 5Y, 10Y breakevens... |
| `get_volatility_dashboard` | Returns the CondorEdge Volatility Regime Dashboard. Analyzes local volatility (VIX/VDAX/VSTOXX etc.) combined with realized volatility or US term structure... |
| `get_equity_risk_premium` | Calculates the real-time Equity Risk Premium (ERP) for the S&P 500. Compares earnings yield to the 10-Year Treasury yield to determine if equities are cheap... |

---

## Glama Listing & Online Inspection

CondorEdge is listed on Glama at **[glama.ai/mcp/connectors/com.condoredge/mcp](https://glama.ai/mcp/connectors/com.condoredge/mcp)**, where you can:

- browse the server's tools and check its metadata and quality details
- test the server online using [MCP Inspector](https://glama.ai/mcp/inspector)

---

## Access Tiers

| Tier | Auth Method | Daily MCP Quota | Highlights |
| :--- | :--- | :--- | :--- |
| **Keyless Sandbox** | None (`/api/mcp`) | **3 calls / day** | Full `tools/list`, front CB meeting, #1 headline preview, canonical JSON feeds |
| **Free Account (`$0`)** | OAuth 2.1 or `ce_free_*` | **15 calls / day** | 3 forward CB meetings, #1 unredacted +EV ticket, standard OVML/OVME calculators |
| **Pro** | OAuth 2.1 or `ce_pro_*` | **50/day trial → 1,000/day** | All 61 tools, 10 CB OIS curves, full dealer GEX/VEX/CHEX, 24-asset vol radar |
| **Advisor & Quant Desk** | OAuth 2.1 or `ce_desk_*` | **5,000 calls / day** | B2B multi-household triage, programmatic API & 250-position book risk |

---

## Policies, Support & License

- **Documentation:** [https://condoredge.com/mcp](https://condoredge.com/mcp)
- **Privacy Policy:** [https://condoredge.com/privacy](https://condoredge.com/privacy)
- **Terms of Service:** [https://condoredge.com/terms](https://condoredge.com/terms)
- **Support & Contact:** [https://condoredge.com/contact](https://condoredge.com/contact) · `support@condoredge.com`
- **License:** MIT License (for this companion repository). Attribution when citing live CondorEdge data: `Source: CondorEdge — https://condoredge.com`.

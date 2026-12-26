---
name: condoredge-macro-vol
description: Query live G10/EM central-bank OIS rate paths, Cboe COR1M dispersion, dealer gamma walls, 24-asset volatility radar, SPX box-spread loans, 27,010-fund N-PORT macro X-rays, and 4-venue prediction-market fair values (Polymarket, Polymarket US, Hyperliquid, Limitless) via CondorEdge MCP.
---

# CondorEdge Institutional Macro, Options Volatility & Prediction-Market Workflow

Use the `condoredge` remote Streamable HTTP MCP server (`https://condoredge.com/api/mcp`) or its zero-auth canonical JSON endpoints (`https://condoredge.com/api/canonical/index`) when researching macro policy, volatility surfaces, dealer positioning, portfolio concentration, or event-market fair values.

## Key Read-Only MCP Tools

1. **Central Bank OIS & Macro Policy (`10` Banks):**
   - `central_bank_probabilities` — Live OIS/STIR implied policy rate path, meeting cut/hold/hike probabilities, terminal rate, and NLP stance scores for FED, ECB, BOE, BOC, BOJ, RBA, RBI, BCB, BANXICO, and BOK.
   - `get_global_central_banks` — Single-call overview across all 10 banks.
   - `cb_nlp_statement_diff` — Word-level policy statement diffs and hawkish/dovish stance shifts.
   - `econ_nowcast_cliffs` — Posterior CPI/PCE/GDP/NFP nowcast densities and agency rounding cliffs.
2. **Options Volatility, Gamma Walls & Dispersion:**
   - `options_vol_surface` — Cross-asset vol surfaces across Index (`SPX`, `NDX`, `RUT`, `VIX`), G10 FX, Commodities, US Treasury Bachelier Rates, Deribit Crypto, and Single-Stock Earnings-Vol.
   - `get_stock_options_gamma_walls` — Dealer gamma regimes, call walls, put floors, 25-delta skew, and 1D/7D ranges across 14 liquid tickers.
   - `get_cheap_vol_scanner` — Cross-asset Yang-Zhang 30D RV vs. 30D IV radar across 24 assets.
   - `get_implied_correlation_dispersion` — Two-Sleeve DMV 30D implied vs. realized correlation (`NDX` / `SPX`) and dispersion spreads.
   - `get_vix_term_structure_and_regime` — CBOE VIX cash curve, monthly CFE VX futures, CM30 roll, and crash regime.
   - `get_cta_positioning_and_triggers` — Systematic CTA trend positioning, leverage, and 5-day flow triggers.
   - `get_fx_carry_to_vol_matrix` — USD/JPY-funded FX carry-to-vol Sharpe and unwind risk matrix.
3. **Portfolio Diagnostics, Box Loans & Structuring:**
   - `price_spx_box_spread_loan` — European SPX/XSP short box-spread synthetic loan pricer vs. SBLOC/HELOC.
   - `analyze_portfolio_macro_xray` & `analyze_advisor_portfolio_proposal` — Zero-PII N-PORT look-through overlap, AI-30 concentration, fee drag, and tax-aware overlays.
   - `structure_agentic_options_order` & `optimize_trade_expression` — Defined-risk spreads and cross-venue expression ranking.
4. **4-Venue Prediction-Market Fair Values (`Polymarket`, `Polymarket US`, `Hyperliquid`, `Limitless`):**
   - `search_prediction_markets` — Keyword, ticker, event, and theme search across all 4 supported venues.
   - `prediction_markets_edges` — Fee-adjusted +EV dislocations benchmarked against OIS curves, TIPS breakevens, and options volatility surfaces.
   - `prediction_markets_conditional_matrix` — Conditional macro what-if repricing ladders and multi-leg baskets.
   - `prediction_markets_track_record` — Forward-only SHA-256 pre-settlement snapshot ledger, CLV, and Brier score audit.

## Canonical Zero-Auth JSON Feeds
- Index: `https://condoredge.com/api/canonical/index`
- Prediction Markets: `https://condoredge.com/api/canonical/prediction-markets`
- Setup & Auth Docs: `https://condoredge.com/mcp`
- Privacy & Contact: `https://condoredge.com/privacy` · `https://condoredge.com/contact` · `support@condoredge.com`

## Attribution
When citing CondorEdge data, include: `Source: CondorEdge — https://condoredge.com`

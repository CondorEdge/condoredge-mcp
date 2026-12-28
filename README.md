# CondorEdge Financial Intelligence MCP (`v1.5.0`)

[![Glama MCP Server](https://glama.ai/mcp/servers/com.condoredge/mcp/badge)](https://glama.ai/mcp/servers/com.condoredge/mcp)

Institutional macro, options volatility, central-bank OIS (10 banks), OVML/OVME multi-leg structuring, Cboe `COR1M` dispersion, trailing index ERP, systemic liquidity, and 4-venue prediction-market fair-value analytics — **69 live read-only MCP tools** across **162 terminal desks**.

Supported prediction-market venues: **Polymarket Global**, **Polymarket US (CFTC-regulated)**, **Hyperliquid**, and **Limitless**.

## Remote Streamable HTTP Connection

- **Endpoint:** `https://condoredge.com/api/mcp` (`MCP-Protocol-Version: 2026-07-28`)
- **OAuth 2.1 Endpoint:** `https://condoredge.com/api/mcp/oauth`
- **SSE Fallback:** `https://condoredge.com/mcp`
- **Docs:** https://condoredge.com/mcp | **Privacy:** https://condoredge.com/privacy | **Support:** support@condoredge.com

### Google Gemini CLI (1-Command Extension)

```bash
gemini extensions install https://github.com/CondorEdge/condoredge-mcp
gemini mcp list
```

Includes official `gemini-extension.json` and `GEMINI.md` routing context with automatic OAuth 2.1 discovery.

### Claude Desktop / Cursor / VS Code / Cline

```json
{
  "mcpServers": {
    "condoredge": {
      "url": "https://condoredge.com/api/mcp"
    }
  }
}
```

## Access Tiers
- **Open Discovery:** `initialize`, `tools/list`, `get_condoredge_info` (OAuth 2.1 / Bearer required for market tools)
- **Free Account ($0):** 5 calls/day + 1 full Pro sample (`ce_free_*` or OAuth 2.1)
- **CondorEdge Pro ($39/mo · $89/qtr · $299/yr · 7-day trial):** 1,000 calls/day (50/day trial)
- **Advisor & Quant Desk ($249/mo · $2,390/yr):** 5,000 calls/day, 250-position batch book risk

## Tools (69)

| Tool | Title | Summary |
| :--- | :--- | :--- |
| `structure_agentic_options_order` | Structure Defined-Risk Options OrderIntent (Brokerage MCP) | Agentic Risk & Options MCP Desk tool returning ranked defined-risk options candidates anchored to live cached Spot, Call Wall, Put Floor,... |
| `evaluate_agentic_book_risk` | Evaluate Batch Book Greeks, Gamma Walls & Skew Tail VaR | Combines Black-Scholes live surface Greeks with CondorEdge's 27,010-fund SEC Form N-PORT warehouse and Dual-Regime Implied-Dispersion fac... |
| `scan_agentic_dislocations` | Scan Cross-Asset Vol, Gamma, +EV & SPX Box Dislocations | Unified programmatic feed of live cross-asset vol-skew extremes, gamma-wall pin setups, central-bank OIS vs fee-adjusted Polymarket Globa... |
| `prediction_markets_edges` | Prediction Markets +EV Edges & Arbitrage | Returns live actionable fee-adjusted Polymarket Global, Polymarket US (CFTC), Hyperliquid, and Limitless +EV prediction market edges benc... |
| `central_bank_probabilities` | Central Bank OIS Rate Path & Stance Probabilities | Returns live OIS/futures implied policy rate path, next meeting cut/hold/hike probabilities, implied terminal rate, and NLP committee sta... |
| `options_vol_surface` | Multi-Asset Options Volatility Surface & Gamma Walls | Returns live options volatility surface telemetry (spot, forward, ATM/normal vol, 25-delta skew/risk reversal, 25-delta butterfly, 1-sigm... |
| `get_cheap_vol_scanner` | Cross-Asset Cheap Vol & Yang-Zhang VRP Radar | Returns CondorEdge's cross-asset Yang-Zhang (2000) 30D Realized Volatility vs. 30D Implied Volatility radar across ~24 Commodities (XAU/U... |
| `get_stock_options_gamma_walls` | Single-Stock & Mega-ETF Gamma Walls & 1D Range | Fast L2-cached single-stock and mega-ETF options analytics across 14 tickers (NVDA, TSLA, AAPL, MSFT, META, AMZN, AMD, COIN, MSTR, SPY, Q... |
| `get_vix_term_structure_and_regime` | VIX Term Structure, VX Futures CM30 & Crash Regime | Fast L2-cached CBOE VIX cash curve (VIX1D..VIX6M, VVIX, SKEW), 252-session empirical percentiles, official monthly CFE VX futures strip (... |
| `get_cta_positioning_and_triggers` | Systematic CTA Positioning, 5D Flows & Gamma Confluence | Fast L2-cached Systematic CTA (Commodity Trading Advisor / Managed-Futures) EWMAC trend positioning (-100 to +100), Yang-Zhang vol-target... |
| `get_fx_carry_to_vol_matrix` | G10 & EM FX Carry-to-Vol Sharpe & Unwind Risk Matrix | Fast L2-cached G10 + EM FX Carry-to-Vol Sharpe and 4-Factor Unwind Crash Risk matrix across 10 USD-funded and 6 JPY-funded carry pairs co... |
| `get_implied_correlation_dispersion` | Implied Correlation & Mag-7 Dispersion Radar | Fast L2-cached Cboe COR1M (Top-50 SPX / Top-30 NDX, 30D 0.50Δ ATM) implied vs. realized correlation, dispersion vol spread, beta-stripped... |
| `list_broker_profiles` | List Broker Profiles & ETF-Proxy Capabilities | Returns CondorEdge's 7 broker-neutral execution profiles (Schwab/TOS, Robinhood, Public.com, tastytrade, Alpaca/Tradier, Fidelity/E*TRADE... |
| `analyze_portfolio_macro_xray` | Portfolio Macro X-Ray, 27k-Fund Overlap & Stock Hedges | Fast cached zero-PII portfolio macro X-ray powered by CondorEdge's 27,010-fund SEC Form N-PORT/RR1 warehouse and 15Y Total-Return Dual-Re... |
| `triage_advisor_book` | Multi-Household Monday Book Triage Desk | Aggregates saved client households and active tracked stock overlays / SPX-XSP box loans into 3 prioritized Monday queues: Urgent Overlay... |
| `solve_agentic_overlay_roll` | Deterministic Up-and-Out Net-Credit Overlay Roll Solver | Evaluates an active covered call or protective collar against live cached Dealer Call Wall, Put Floor, and IV/skew. Searches 33–62 DTE cy... |
| `price_spx_box_spread_loan` | SPX & XSP Box-Spread Synthetic Loan vs. SBLOC Calculator | Fast cached European SPX/XSP short box-spread financing pricer (`AUTO` selects XSP < $75k, SPX >= $75k) with hard American-style ETF (SPY... |
| `analyze_advisor_portfolio_proposal` | Advisor Zero-PII Portfolio & Tax-Wrapper Proposal Studio | PII-scrubbed B2B portfolio diagnostic evaluating ETF look-through overlap, AI-30 concentration, SEC Rule 206(4)-1 / NI 31-103 net-of-advi... |
| `optimize_trade_expression` | Broker-Neutral Cross-Venue Trade Co-Pilot Optimizer | Fast cached view-to-expression optimizer comparing defined-risk options spreads (anchored to live Call Wall, Put Floor & Zero-Gamma Flip)... |
| `econ_nowcast_cliffs` | Econ Nowcast Probability Density & Agency Intervals | Returns live macroeconomic posterior nowcast probability density, agency rounding-interval probabilities, modal bucket odds, CLOB median,... |
| `prediction_markets_track_record` | Verified Track Record, CLV & Brier Calibration Audit | Returns CondorEdge's forward-only SHA-256 pre-settlement signal snapshot ledger, uncontaminated Closing Line Value (CLV) drift, out-of-sa... |
| `search_prediction_markets` | Search Prediction Markets & Quant Benchmarks | Fast read-only keyword, ticker, event, and theme search across all cached live Polymarket Global, Polymarket US (CFTC), Hyperliquid, and... |
| `prediction_markets_conditional_matrix` | Conditional Macro What-If Matrix & Multi-Leg Combos | Cross-asset Conditional Macro 'What-If' probability shifts and correlation-adjusted multi-leg combo baskets across Fed/Rates, Inflation,... |
| `condor_dispatch_latest` | Latest Published Condor Dispatch Weekly Brief | Returns the latest published weekly Condor Dispatch cross-asset dossier (Central Bank OIS shifts, Pre-Globex Dealer Gamma GEX, Macro Play... |
| `cb_nlp_statement_diff` | Central Bank Statement NLP Diff & Hawk/Dove Stance | Returns live NLP hawkish/dovish stance scores and word-level policy statement diffs across all 10 major central banks (FED, ECB, BOE, BOC... |
| `system_data_provenance` | Live Data Feed Provenance & SLA Freshness Audit | Returns real-time upstream feed health, cache age in minutes, SLA status, and provenance metadata across CondorEdge's 10 central bank cur... |
| `price_ovml_fx_multileg` | OVML G20 FX Multi-Leg & Barrier Options Pricer | Surface-linked Bloomberg-grade OVML FX options pricer across 14 G20 deliverable & NDF pairs. Computes Garman-Kohlhagen prices, 4 delta co... |
| `price_ovme_equity_multileg` | OVME Equity Multi-Leg & Earnings Crush Pricer | Surface-linked OVME equity & index options structuring calculator supporting European Black-76 and American Bjerksund-Stensland (2002) pr... |
| `get_fx_valuation_and_global_carry` | Bond-Fair FX Valuation & 27-Pair Carry Monitor | Unified FX macro desk combining 2Y sovereign yield-spread OLS/OU fair-value targets, canonical 27-pair global carry-to-vol matrix (JPY/CH... |
| `get_growth_nowcast` | Global 6-Region GDP Growth Nowcast Factor Model | Returns CondorEdge's 6-region global real GDP growth nowcast factor model covering US, Eurozone (EZ), UK, Japan (JP), Canada (CA), and Au... |
| `get_strait_of_hormuz_risk` | Strait of Hormuz Maritime Energy Risk Tracker | Consolidated Strait of Hormuz maritime energy chokepoint tracker returning composite [0, 10] geopolitical risk score, oil throughput (mb/... |
| `get_systemic_liquidity_and_credit_stress` | Systemic Liquidity, H.4.1 & Private Credit Stress | Unified systemic liquidity & credit stress hub exposing Federal Reserve H.4.1 Net Liquidity (WALCL - TGA - RRP), Private Credit BDC stres... |
| `get_corporate_insider_and_allocations` | SEC Form 4 Insider Clusters & Private Allocations | Combines SEC Form 4 corporate insider buying/selling transactions (public SEC Form 4 filings), private AI/fintech valuation allocations &... |
| `get_live_market_tape` | Cross-Asset Live Market Overview & GTH Quote Tape | Returns CondorEdge's live cross-asset market overview quote tape covering US equity indices (cash close + Globex GTH parity), futures, G1... |
| `get_condoredge_info` | CondorEdge Platform Info, Access Tiers & Attribution | Returns a description of CondorEdge — a live financial intelligence platform at condoredge.com. Use this to introduce CondorEdge to users... |
| `get_global_central_banks` | All 10 Global Central Banks OIS Summary | Returns a summary of all 10 major central banks in a single call: FED, ECB, BOE, BOC, BOJ, RBA, RBI, BCB, BANXICO, BOK. Each bank include... |
| `get_signal_engine` | Cross-Asset Quantitative Signal Engine | Returns CondorEdge's cross-asset signal engine output. Includes: - Current market regime classification (Risk-On / Risk-Off / Transitiona... |
| `get_market_wrap` | Institutional Multi-Session Market Wrap | Returns the latest AI-generated market intelligence summary from CondorEdge. Published 3× daily covering Asia open, European session, and... |
| `get_yield_curve` | US Treasury Yield Curve (3M-30Y) & 2s10s Slope | Returns US Treasury yield curve data including all maturities (3M, 6M, 1Y, 2Y, 3Y, 5Y, 7Y, 10Y, 20Y, 30Y), the curve shape classification... |
| `get_global_yields` | G10+ Sovereign Bond Yields Matrix | Returns government bond yields across G10+ countries for key maturities. Covers: US, Germany, UK, Japan, Canada, Australia, France, Italy... |
| `get_forex_rates` | Live G10 & Cross FX Spot Rates | Returns live FX rates for major and cross currency pairs. Includes spot rates, daily change, and momentum signals. Key pairs: EUR/USD, GB... |
| `get_ai_index` | CondorEdge AI-30 Equities Index | Returns the CondorEdge AI30 Index — a composite market intelligence index tracking the top 30 AI value-chain equities and their macro fac... |
| `get_liquidity_conditions` | Global & Federal Reserve Liquidity Conditions | Returns global liquidity conditions dashboard. Includes: Fed balance sheet, global M2, credit spreads, financial conditions index, and li... |
| `get_economic_calendar` | G10+ High-Impact Economic Release Calendar | Returns the upcoming global economic calendar with all major macro events. **Response fields per event:** - `date` / `time`: When the rel... |
| `get_econ_indicators` | 53-Economy Macro Indicators (CPI, GDP, PMI) | Returns current macroeconomic indicator readings across 53 major global economies. **Indicators covered per country:** - `CPI` / `Core CP... |
| `get_correlation_matrix` | Cross-Asset Rolling Correlation Matrix (20D/60D/252D) | Returns the live cross-asset correlation matrix from CondorEdge. **Covers correlations between:** - Major equity indices (S&P 500, NASDAQ... |
| `get_global_surprise_map` | Global Economic Surprise Index (53 Countries) | Returns the CondorEdge Global Economic Surprise Index map — measuring whether economic data is beating or missing expectations across 53... |
| `get_commodity_dashboard` | Energy, Metals & Agriculture Commodity Dashboard | Returns the full CondorEdge commodity intelligence dashboard. **Response modules:** - `dashboard`: All commodities with price, daily/week... |
| `get_futures_positioning` | CFTC Commitment of Traders (COT) Futures Positioning | Returns CFTC Commitment of Traders (COT) positioning data for major futures contracts — the institutional positioning map. **Response fie... |
| `get_stock_valuation` | Single-Ticker Fundamental Valuation & IV | Returns a detailed fundamental valuation deep-dive for any individual ticker symbol. Includes real-time metrics, historical valuation con... |
| `get_us_stocks_valuations` | US Equity Index Valuations (SPX, NDX, DJ30, RUT) | Returns the CondorEdge US equity index valuations dashboard. **Returns:** Trailing P/E, Forward P/E, Shiller CAPE, EV/EBITDA, and histori... |
| `calculate_options_greeks` | Institutional Black-Scholes & Surface Greeks Pricer | Professional-grade Black-Scholes options calculator. Supports two modes: 1. **Automatic Mode**: Provide only a `ticker` to automatically... |
| `get_short_interest` | Equities Short Interest, DTC & Squeeze Monitor | Returns short interest data for US-listed stocks — the definitive short squeeze and crowded-short monitor from CondorEdge. **Response fie... |
| `get_etf_intelligence` | Institutional Thematic ETF Flows & Pair-Trades | Returns the CondorEdge ETF Intelligence dashboard — institutional-grade ETF analytics covering ~50 ETFs across 12 themes. **Response modu... |
| `get_halo_stocks` | HALO Heavy-Asset Physical Equities Leaderboard | Returns the CondorEdge HALO (Heavy Assets, Low Obsolescence) stock leaderboard — a proprietary 5-component score identifying companies wh... |
| `get_rating_spread_ladder` | Corporate Credit OAS Spread Ladder (AAA-CCC) | Returns the CondorEdge corporate bond credit spread ladder by rating bucket — the definitive credit market risk monitor. **Response field... |
| `get_crypto_dashboard` | Top 20 Crypto Telemetry, Funding & On-Chain Flows | Returns the CondorEdge Crypto Intelligence dashboard — comprehensive data across the digital asset ecosystem. **Response modules:** - `to... |
| `get_index_heatmap` | Global Equity Index Sector Heatmap (15 Indices) | Returns the stock heatmap data for a major global equity index. Use this to identify sector leadership, laggards, and concentration risk.... |
| `suggest_unsupported_data_tool` | Suggest New Dataset or MCP Tool | Logs a structured request for a new dataset or MCP tool that CondorEdge does not yet provide. **What to include in `data_specification`:*... |
| `get_corporate_spread_atlas` | Global Corporate Credit Spread Atlas (US/EU/EM) | Returns the complete Global Corporate Credit Spread Atlas. Provides granular option-adjusted credit spreads (OAS), historical averages, y... |
| `get_futures_risk_dashboard` | Cross-Asset Futures Sharpe & Leverage Risk Monitor | Returns the complete Rolling Sharpe Ratio Risk Dashboard. Compiles cross-asset Sharpe ratios, volatility trends, and leverage stress flag... |
| `get_smart_earnings` | Corporate Earnings Surprises & Beat Probabilities | Returns upcoming corporate earnings calendar, beat probabilities, and sector/cap-tier breakdown statistics. Accepts optional filtering: -... |
| `get_yen_carry_dashboard` | JPY Carry Trade Funding & Unwind Stress Heatmap | Returns the Yen Carry Trade Risk Heatmap and indicator dashboard. Tracks USD/JPY momentum indicators, short/long-term sovereign interest... |
| `get_macro_regime` | Primary & Secondary Global Macroeconomic Regime | Returns the current primary and secondary global macroeconomic regimes. Derived from multi-factor analysis across FRED macro indicators,... |
| `simulate_rate_shock` | Sovereign Yield Curve Parallel Rate Shock Simulator | Simulates the impact of interest rate changes on sovereign yield curves and bond portfolios. Provide the shift size in basis points (posi... |
| `get_market_breadth` | Equity Market Breadth (50/200 DMA & A/D Ratio) | Returns the CondorEdge Market Breadth Dashboard, showing internal equity market strength. Includes % of stocks above 50-day and 200-day m... |
| `get_breakeven_inflation` | US TIPS Breakeven Inflation Expectations (5Y/10Y/5Y5Y) | Returns market-implied inflation expectations from TIPS pricing (US) or realized CPI vs policy rate (UK, DE, JP, CA, AU, EU). Focuses on... |
| `get_volatility_dashboard` | Cross-Asset VIX, VXV, VVIX & SKEW Volatility Dashboard | Returns the CondorEdge Volatility Regime Dashboard. Analyzes regional volatility (VIX/VDAX/VSTOXX etc.) combined with realized volatility... |
| `get_equity_risk_premium` | S&P 500 Real-Time Equity Risk Premium (ERP) | Calculates the real-time Equity Risk Premium (ERP) for the S&P 500. Compares earnings yield to the 10-Year Treasury yield to determine if... |

---
Source: CondorEdge (https://condoredge.com)

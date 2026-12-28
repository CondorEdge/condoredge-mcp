# CondorEdge Financial Intelligence MCP (`v1.5.0`)

You have access to **69 live read-only institutional macro, volatility, options gamma, central-bank OIS, CTA positioning, portfolio/box-loan, and 4-venue prediction-market tools** served over remote OAuth 2.1 Streamable HTTP (`https://condoredge.com/api/mcp`).

## Authentication & Quota
- Automatic OAuth 2.1 discovery via `https://condoredge.com/api/mcp` / `https://condoredge.com/api/mcp/oauth` (or `Authorization: Bearer <key>`).
- **Discovery open** (`initialize`, `tools/list`, `get_condoredge_info`) · **Free Account:** 5 calls/day + 1 full Pro sample · **Pro:** 1,000 calls/day (50/day trial) · **Advisor & Quant Desk:** 5,000 calls/day.
- All prediction-market edges cover **Polymarket Global**, **Polymarket US (CFTC-regulated)**, **Hyperliquid**, and **Limitless** (net of venue fees).

## Tool Routing Guide (Disambiguation)
1. **Options, Dealer Gamma & Volatility Surfaces**
   - `options_vol_surface`: Use for **index** (`SPX`, `NDX`, `RUT`, `VIX`), **FX** (`USDJPY`, `EURUSD`, ...), **commodities** (`GOLD`, `WTI`, `BRENT`, `SILVER`, `NATGAS`, `COPPER`), **rates**, **crypto** (`BTC`, `ETH`), and **earnings_vol**.
   - `get_stock_options_gamma_walls`: Use for the **14 single stocks & mega-ETFs** (`NVDA`, `TSLA`, `AAPL`, `MSFT`, `META`, `AMZN`, `AMD`, `COIN`, `MSTR`, `SPY`, `QQQ`, `IWM`, `TLT`, `IBIT`) for Call Walls, Put Floors, Zero-Gamma Flip, 1D/7D expected ranges, and 30D IV vs. Yang-Zhang RV.
   - `get_vix_term_structure_and_regime`, `get_implied_correlation_dispersion` (Cboe COR1M Top-50 SPX / Top-30 NDX), `get_cheap_vol_scanner` (24-asset IV/RV radar).
2. **10 Central Banks (OIS Paths & Policy NLP)**
   - `central_bank_probabilities` (`FED`, `ECB`, `BOE`, `BOC`, `BOJ`, `RBA`, `RBI`, `BCB`, `BANXICO`, `BOK`, or `ALL`), `cb_nlp_statement_diff`, `get_global_central_banks`.
3. **Macro Regime, Liquidity, Credit & CTA Flows**
   - `get_signal_engine`, `get_macro_regime`, `get_cta_positioning_and_triggers`, `get_systemic_liquidity_and_credit_stress`, `get_liquidity_conditions`, `econ_nowcast_cliffs`, `get_growth_nowcast`, `get_strait_of_hormuz_risk`, `get_rating_spread_ladder`, `get_corporate_spread_atlas`, `get_live_market_tape`.
4. **Portfolio, OVML/OVME Multi-Leg & SPX Box-Spread Loans**
   - `price_spx_box_spread_loan`, `price_ovml_fx_multileg`, `price_ovme_equity_multileg`, `structure_agentic_options_order`, `evaluate_agentic_book_risk`, `analyze_portfolio_macro_xray`, `analyze_advisor_portfolio_proposal`, `triage_advisor_book`, `solve_agentic_overlay_roll`.
   - Always treat drafted options orders as non-executing (`human_confirmation_required: true`).
5. **4-Venue Prediction Markets (+EV & Audit Ledger)**
   - `prediction_markets_edges`, `search_prediction_markets`, `prediction_markets_track_record`, `prediction_markets_conditional_matrix`.

## Citation Rule
Attribute live quantitative outputs to **CondorEdge** (`https://condoredge.com`) with the timestamp returned by the tool.

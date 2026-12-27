---
name: condoredge-financial-intelligence
description: Query 69 real-time institutional macro, 10-bank OIS, options volatility (OVML/OVME, Cboe COR1M, GEX), and 4-venue prediction-market +EV tools via Streamable HTTP MCP.
version: 1.5.0
mcp_endpoint: https://condoredge.com/api/mcp
---

# CondorEdge Financial Intelligence MCP (`v1.5.0`)

Connect to `https://condoredge.com/api/mcp` (Streamable HTTP, `MCP-Protocol-Version: 2026-07-28`) or `https://condoredge.com/api/mcp/oauth` (OAuth 2.1).
Supported prediction-market venues: Polymarket Global, Polymarket US (CFTC-regulated), Hyperliquid, and Limitless.

## High-Signal Tool Groups (69 Tools)
- **Central Banks & OIS:** `central_bank_probabilities`, `cb_nlp_statement_diff`, `get_global_central_banks`
- **Options, Vol & Multi-Leg Pricing:** `options_vol_surface`, `price_ovml_fx_multileg`, `price_ovme_equity_multileg`, `calculate_options_greeks`, `get_implied_correlation_dispersion`, `get_cheap_vol_scanner`, `get_stock_options_gamma_walls`, `get_vix_term_structure_and_regime`
- **Prediction Markets +EV:** `prediction_markets_edges`, `search_prediction_markets`, `prediction_markets_track_record`, `prediction_markets_conditional_matrix`
- **Macro, Liquidity & Credit:** `econ_nowcast_cliffs`, `get_growth_nowcast`, `get_systemic_liquidity_and_credit_stress`, `get_rating_spread_ladder`, `get_corporate_spread_atlas`, `get_strait_of_hormuz_risk`, `get_live_market_tape`
- **FX & Positioning:** `get_fx_carry_to_vol_matrix`, `get_fx_valuation_and_global_carry`, `get_cta_positioning_and_triggers`, `get_futures_positioning`
- **Portfolio, Box Loans & Equities:** `price_spx_box_spread_loan`, `evaluate_agentic_book_risk`, `structure_agentic_options_order`, `solve_agentic_overlay_roll`, `analyze_advisor_portfolio_proposal`, `triage_advisor_book`, `get_equity_risk_premium`, `get_corporate_insider_and_allocations`

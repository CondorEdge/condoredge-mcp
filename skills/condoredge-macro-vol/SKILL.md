---
name: condoredge-macro-vol
description: Query live G10/EM Central Bank OIS rate paths, 6 cross-asset options volatility surfaces, OVML/OVME multi-leg option pricers, Dealer Gamma (GEX/VEX/CHEX), and 4-venue prediction-market +EV arbitrage via CondorEdge MCP.
---

# CondorEdge Institutional Macro & Volatility Workflow

Use the `condoredge` MCP server (`https://condoredge.com/api/mcp`) whenever pricing options, inspecting volatility skew, checking central bank rate expectations, or evaluating prediction-market probabilities:

1. **Central Bank Policy & Macro Liquidity:** Call `central_bank_probabilities` for implied OIS rate paths across 10+ central banks (Fed, ECB, BoJ, BoE, BoC, RBA, PBoC, Banxico, BCB, RBI) and `econ_nowcast_cliffs` for CPI/GDP rounding cliffs.
2. **Cross-Asset Volatility Surfaces:** Call `options_vol_surface` across Index (`SPX`, `XSP`, `NDX`, `RUT`, `VIX`), G20 FX (`EURUSD`, `USDJPY`, `USDMXN`, etc.), Commodities (`CL`, `GC`, `BZ`, `SI`, `NG`, `HG`), US Treasury Bachelier Rates (`2Y`, `5Y`, `10Y`, `30Y`), Deribit Crypto (`BTC`, `ETH`, `SOL`, `XRP`), and Single-Stock Earnings-Vol (`NVDA`..`MSTR`).
3. **Dealer Positioning & Multi-Leg Structuring:** Call `dealer_gamma_and_greeks_exposure` for Zero-Gamma Flip, Put/Call Walls, VEX, and CHEX, and `price_multi_leg_options_structure` for Iron Condors, Zero-Cost FX Seagulls, Bachelier yield spreads, Post-Earnings IV Crush, and CME Classic/Micro futures delta/DV01 hedges.
4. **Prediction-Market Arbitrage:** Call `search_prediction_markets` (for fast keyword/theme discovery across all 4 venues) or `prediction_markets_edges` / `price_digital_barrier_and_pm_arbitrage` to benchmark Kalshi, Polymarket, Hyperliquid, and Limitless CLOB odds against live derivatives surfaces.

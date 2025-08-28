Here’s a markdown draft with the threading you asked for — we first motivate with the **symmetric dependency problem**, then show how **UPM/LPM asymmetries** reveal it, and then naturally extend into the trading strategy.

---

# Paper game plan (arXiv-ready)

## Title (working)

**Directional Partial Moments for Pairs Trading: Asymmetric Dependence in Crypto Markets**

---

## Abstract (100–150 words)

One-liner problem: correlation averages regimes → misleads pairs trading.
Contribution: define convergent/divergent upper/lower partial-moment dependence metrics (CUPM/DUPM/CLPM/DLPM) + a tradable model.
Method: rolling estimation, regime-conditional signals, robust backtesting.
Results: (placeholder) show SR/Calmar uplift vs corr/cointegration baselines.
Implications: state-dependent dependence matters in crypto.

---

## 1. Introduction

* Why stat-arb in crypto (24/7 markets, structural breaks, fat tails).
* Pitfalls of Pearson correlation/OLS cointegration under asymmetry.
* Our idea: quadrant/state-conditioned partial moments → better convergence signal.

**Contributions (bulleted):**

* New metrics: CUPM/DUPM/CLPM/DLPM.
* Estimator properties (robust rolling medians, partial-moment order).
* Trading algorithm and empirical gains.
* Robustness checks and interpretability.

---

## 2. Related Work

* Correlation/cointegration pairs trading (Gatev et al., Vidyamurthy).
* Asymmetric dependence & tail measures (copulas, downside correlation).
* Crypto pairs trading literature; microstructure concerns.
* Position our metric vs rank correlation, tail dependence, MARS/GAM nonlinearity.

---

## 3. Motivation: Symmetric vs Asymmetric Dependence

* Standard correlation assumes **symmetric dependence** (upside vs downside treated equally).
* But in crypto, upside co-movement ≠ downside co-movement (basis trades, liquidations, stablecoin stress).
* **Threading idea:** Instead of jumping directly to methodology, we **empirically illustrate the failure of symmetric dependence.**

### 3.1 Illustrative Evidence

* Compute **rᵤₚ** and **r↓** ratios (UPM- and LPM-based) for top crypto pairs.
* Identify pairs with largest deviations (`|rᵤₚ − r↓|`).
* Show heatmap/scatter: many pairs are strongly dependent in one tail but weak in the other.
* Interpretation: correlation hides this because it **averages the quadrants**.

### 3.2 Implication for Trading

* A correlation-based pairs trader enters spreads assuming **mean reversion** symmetric in both directions.
* But if only one regime converges, trader suffers asymmetric drawdowns.
* This motivates **Directional Partial Moments** as a solution.

---

## 4. Methodology: Directional Partial Moments

Let $(X_t, Y_t)$. Define thresholds $m_X, m_Y$ (rolling medians). Quadrants:

* Convergent–upper: $Q^C_U = 1[X_t \ge m_X, \, Y_t \ge m_Y]$
* Convergent–lower: $Q^C_L = 1[X_t < m_X, \, Y_t < m_Y]$
* Divergent–upper: $Q^D_U = 1[X_t \ge m_X, \, Y_t < m_Y]$
* Divergent–lower: $Q^D_L = 1[X_t < m_X, \, Y_t \ge m_Y]$

Partial moment magnitudes:

$$
UPM^C_t = (X_t - m_X)^+ (Y_t - m_Y)^+ , \quad 
UPM^D_t = (X_t - m_X)^+ (m_Y - Y_t)^+
$$

(similarly for LPM).

Rolling aggregates:

$$
CUPM_t = \sum UPM^C_s, \quad DUPM_t = \sum UPM^D_s
$$

$$
CLPM_t = \sum LPM^C_s, \quad DLPM_t = \sum LPM^D_s
$$

Directional dependence ratios:

$$
r^{UP}_t = \frac{CUPM_t}{CUPM_t + DUPM_t}, \quad 
r^{DOWN}_t = \frac{CLPM_t}{CLPM_t + DLPM_t}
$$

Optional signed score:

$$
\Delta r_t = (2r^{UP}_t - 1) w_{up} + (2r^{DOWN}_t - 1) w_{down}
$$

Estimator choices: robust medians vs means, order $k=1$ vs $2$, rolling vs EWMA windows.

---

## 5. Trading Strategy

* **Universe:** top-N liquid crypto pairs.
* **Signal:**

  * Enter convergence when $\Delta r_t$ high & spread z-score > entry threshold.
  * Enter divergence trades when negative.
* **Hedge:** dollar-/beta-/vol-neutral.
* **Sizing:** capped Kelly proxy, vol-targeted.
* **Risk:** stop-loss, time stop, max exposure, fees/funding modeled.
* **Execution:** TWAP, slippage, maker/taker fee handling, latency buffers.

---

## 6. Backtesting Protocol

* **Data:** OHLCV + bid/ask + funding, hourly & 5-min bars.
* **Splits:** walk-forward train/validation/test.
* **Benchmarks:** correlation-sorted pairs, Engle–Granger cointegration, distance method.
* **Metrics:** CAGR, Sharpe, Sortino, Calmar, hit-rate, turnover, drawdowns.
* **Stats:** White’s RC / SPA for data-snooping robustness.

---

## 7. Results

* Main performance table: strategy vs baselines (out-of-sample).
* Ablations: thresholds, order $k$, window $W$, EWMA vs SMA.
* Regime breakdowns: bull vs bear, high vs low vol, funding positive vs negative.
* Robustness: exchanges, fees, slippage, time granularity.

---

## 8. Discussion

* Why asymmetry matters in crypto microstructure (liquidations, stablecoin runs, convex leverage).
* When the edge weakens (structural breaks, basis dislocations).
* Interpretability: quadrant mass visualizations help explain spread behavior.

---

## 9. Limitations & Future Work

* Stationarity and liquidity shock concerns.
* Survivorship bias.
* Extensions: copula-inspired asymmetric tails, multivariate triplets.

---

## 10. Reproducibility & Ethics

* Deterministic seeds, pinned data snapshots, Docker configs.
* Market impact & fair API usage.

---

## 11. Conclusion

Directional partial moments capture **state-dependent convergence** and turn it into a **tradable edge**.

---
# Monte Carlo Stock Price Simulator

A high-performance Haskell implementation of a Monte Carlo simulator for financial assets, utilizing the **Geometric Brownian Motion (GBM)** stochastic process.

## 1. Mathematical Model: Geometric Brownian Motion

The simulator predicts potential future price paths by modeling stock price dynamics as a stochastic process. The core equation used for each time step is:

$$S_{t+\Delta t} = S_t \exp\left( \left(\mu - \frac{\sigma^2}{2}\right)\Delta t + \sigma \sqrt{\Delta t} Z \right)$$

Where:
*   **$S_t$**: Current stock price.
*   **$\mu$**: Annual drift (expected return).
*   **$\sigma$**: Annual volatility (standard deviation of returns).
*   **$\Delta t$**: Time increment (typically $1/252$ for daily steps in a trading year).
*   **$Z$**: A random variable sampled from a Standard Normal Distribution $N(0, 1)$.

### Normal Distribution Sampling
To generate $Z$, the project implements the **Box-Muller transform**, converting uniform random variables $U_1, U_2 \in (0, 1]$ into independent standard normal samples:
$$Z = \sqrt{-2 \ln U_1} \cos(2\pi U_2)$$

---

## 2. Key Metrics & Analysis

The simulator performs thousands of parallel path executions to derive statistical risk metrics:

*   **Expected Price (Mean)**: The arithmetic average of all simulated final prices.
*   **Volatility (StdDev)**: The dispersion of final prices, indicating risk.
*   **Value at Risk (VaR)**:
    *   **VaR 90%**: The price level such that there is a 10% probability of the price falling below it.
    *   **VaR 95%**: The price level such that there is a 5% probability of the price falling below it.
*   **Probability of Profit**: The percentage of simulated paths where the final price is greater than the initial price.

---

## 3. Project Structure

*   **`Types.hs`**: Core data structures (`StockParams`, `SimConfig`, `SimResult`).
*   **`Simulation.hs`**: The engine implementing the GBM logic and statistical aggregators.
*   **`Random.hs`**: Purely functional random number generation using Box-Muller.
*   **`Report.hs`**: Formatting and terminal output logic.
*   **`Main.hs`**: Simulation entry point with predefined market data.

---

## 4. Usage

### Prerequisites
*   [Haskell Stack](https://docs.haskellstack.org/en/stable/README/)

### Build & Run
```bash
# Clone the repository
git clone https://github.com/david/monte-carlo.git
cd monte-carlo

# Build the project
stack build

# Execute the simulation
stack exec monte-carlo-exe
```

---

## 5. Sample Output

```text
=== Monte Carlo Stock Simulator ===

===== AAPL =====
평균 최종가    : 204.81
표준편차       : 52.02
VaR 90%        : 143.23
VaR 95%        : 131.51
수익 확률      : 63.67%
```

---

## 6. Dependencies
*   `base`: Standard Haskell prelude.
*   `random`: Basic random number generation.
*   `vector` & `statistics`: (Planned) For high-performance array operations and advanced analytics.

# Niche Survey Report: Influence of Cryptocurrency on Stock Markets

## 1. Battlefield Map
- Competition level: **Red Ocean** for descriptive/correlation studies (GARCH, VAR); **Blue Ocean** for rigorous causal identification and mechanism analysis.
- Trend: **Rising**. Increased interest following institutional adoption (ETFs) and COVID-19 market shocks.
- Recent top-5 journals presence: **Yes**. QJE (2024), JEL (2022), JEP (2015). However, most empirical work resides in top Finance journals (JBF, JF, RFS).
- Key groups/authors: 
    - Shaen Corbet (Dublin City Univ)
    - Elie Bouri (Holy Spirit Univ of Kaslik)
    - Larisa Yarovaya (Univ of Southampton)
    - Andrew Urquhart (ICMA Centre)
    - Douglas Cumming (Florida Atlantic Univ) - Focus on Regulation.

## 2. Identification Strategy Assessment
- Core causal question: Does volatility in the cryptocurrency market contagiously affect stock market stability?
- Main endogeneity concern: **Simultaneity** (macro shocks affect both) and **Omitted Variable Bias** (investor sentiment, liquidity shocks).
- Feasible strategy: 
    - **Event Study:** Using regulatory bans (e.g., China 2021) or major exchange collapses (FTX).
    - **Instrumental Variable (IV):** Using internet attention (Google Trends) or technical protocol shocks (Halving events) as instruments.
    - **Natural Experiment:** Adoption of Bitcoin as legal tender (El Salvador) vs. comparable neighboring economies.
    - **High-Frequency Identification:** Using millisecond-level data to see which market reacts first to news.
- Data required: 
    - Crypto: CoinMarketCap API, CryptoCompare, Binance Public Data.
    - Stocks: Yahoo Finance, WRDS (CRSP/Compustat), MSCI World Index.
- Verdict: **🟢 Clear path**. Moving beyond simple GARCH to event-based causal analysis offers high publication potential.

## 3. Data Feasibility
- Primary data source: CoinMarketCap (Historical prices), Yahoo Finance (Stock indices).
- Publicly available: **Yes**. Most data is free via APIs or R/Python packages (e.g., `tidyquant`, `crypto2`).
- Estimated collection time: **1 week**.
- Key data limitations: Lack of centralized disclosure; wash trading in crypto may bias volume data.

## 4. Competence Assessment
- Software needed: **R** or **Python** (preferred for API handling and high-frequency data).
- Econometric methods to master: Event Study methodology, VAR-Spillover (Diebold-Yilmaz), IV-2SLS.
- Estimated ramp-up time: **3-4 weeks**.
- Feasibility: **High**.

## 5. Publishing Risk
- Low-hanging fruit potential: **No**. Simple correlation papers are now rejected by good journals.
- Target journals: 
    - *Journal of Banking and Finance* (JBF)
    - *International Review of Financial Analysis* (IRFA)
    - *Finance Research Letters* (FRL - for short, high-impact notes)
    - *Economics Letters*
- Realistic timeline to submission: **4-6 months**.

## 6. Key Papers (5-7 foundational papers)
1. **Trust at Scale: The Economic Limits of Cryptocurrencies and Blockchains** — Budish (2024), *Quarterly Journal of Economics*.
   Role: **Theory/Seminal**. Explains the fundamental economic constraints of crypto.
   Identification: Theoretical model.
   PDF: [❌ No open-access — DOI: 10.1093/qje/qjad049]
2. **Cryptocurrencies as a financial asset: A systematic analysis** — Corbet et al. (2018), *International Review of Financial Analysis*.
   Role: **Survey/Seminal**. Comprehensive look at crypto-stock linkages.
   Identification: Generalized Variance Decomposition (GVD).
   PDF: [✅ Downloaded: 2018_Corbet_Systematic.pdf]
3. **On the hedge and safe haven properties of Bitcoin: Is it really more than a diversifier?** — Bouri et al. (2017), *Finance Research Letters*.
   Role: **Seminal**. Established the "Safe Haven" debate.
   Identification: DCC-GARCH.
   PDF: [✅ Downloaded: 2017_Bouri_SafeHaven.pdf]
4. **Are cryptocurrencies a safe haven for equity markets? An international perspective** — Liu (2019), *International Review of Financial Analysis*.
   Role: **Methodology/Empirical**. Uses Copula models to check tail dependence.
   Identification: Copula-GARCH.
   PDF: [✅ Downloaded: 2019_Liu_International.pdf]
5. **The impact of Bitcoin futures on the cryptocurrency market** — Corbet et al. (2018), *Cumberland*.
   Role: **Event Study**. Analyzes the introduction of regulated derivatives.
   Identification: Event Study.
   PDF: [✅ Downloaded: 2018_Corbet_Futures.pdf]

## 7. Recommendation
- **GO** — Focus on **Causal Impact** via **Regulatory Shocks** or **ETF Approvals**. Avoid simple correlation studies.
- Main risk: Market is extremely noisy; identifying a "clean" shock is difficult.
- Suggested next step: Use `/gap_map` to analyze the 3 downloaded PDFs and find a specific niche in the "institutionalization" phase.

## 8. Project Files
- 📁 Topic folder: `research/crypto-stock-influence/`
- 📄 Report: `reports/scout_niche_check.md`
- 📥 PDFs downloaded: [Check `pdf/` folder]
- 📚 References appended to: `references.bib`

# Niche Survey Report: CBDC Neutrality & Banking

## 1. Battlefield Map
- **Competition level:** **Red Ocean (Theoretical)** / **Blue Ocean (Empirical)**. The theoretical literature on disintermediation is highly saturated. However, empirical studies using actual pilot data (e.g., from China, Brazil, or India) are scarce and offer high publication potential.
- **Trend:** **Rising**. As the G20 and major central banks (ECB, RBI, BCB) move into pilot phases, the demand for policy-relevant empirical analysis is at its peak.
- **Recent top-5 journals presence:** **High**. Papers have appeared in *AER*, *JPE*, *RES*, and *JFE* in 2023-2024.
- **Key groups/authors:**
    - **Dirk Niepelt** (University of Bern/Zurich) — Monetary neutrality.
    - **Fernández-Villaverde** (Penn) — Central bank lending & governance.
    - **Ahnert et al.** (BIS/ECB) — Financial stability and competition.
    - **Linda Schilling** (Wharton) — Equilibrium theory.

## 2. Identification Strategy Assessment
- **Core causal question:** Does the introduction of a retail CBDC lead to bank disintermediation (reduction in deposits and credit supply)?
- **Main endogeneity concern:** Selection bias in pilot cities; timing of CBDC announcements correlated with other economic shocks; reverse causality between bank health and CBDC adoption.
- **Feasible strategy:**
    - **Staggered Difference-in-Differences (DiD):** Leveraging the city-by-city rollout of the e-CNY in China.
    - **Global Games / Structural Modeling:** To assess financial stability and runs.
    - **Natural Experiments:** Looking at sudden policy shifts or technological outages in pilot systems.
- **Data required:** Bank-level balance sheet data (quarterly/monthly), city-level CBDC transaction volume, household deposit surveys.
- **Verdict:** 🟢 **Clear path** for empirical work using staggered DiD on Asian/Latin American pilots.

## 3. Data Feasibility
- **Primary data source:** China e-CNY pilot reports, RBI (India) sandbox data, Wind Financial Database, Bank of International Settlements (BIS) CBDC Tracker.
- **Publicly available:** Partial (Bank level stats available; pilot usage often requires institutional access or proxy variables).
- **Estimated collection time:** 4-6 weeks for cleaning high-frequency banking stats.
- **Key data limitations:** Lack of individual-level transaction logs (privacy protection); difficulty in separating CBDC effect from other digital payment apps (Alipay/WeChat).

## 4. Competence Assessment
- **Software needed:** Stata (for micro-econometrics/DiD) or R (for network analysis).
- **Econometric methods to master:** Staggered DiD (Callaway & Sant’Anna, 2021), Event Studies, DSGE (if doing theoretical extensions).
- **Estimated ramp-up time:** 3 weeks for method mastery.
- **Feasibility:** High (for researchers with strong econometrics background).

## 5. Publishing Risk
- **Low-hanging fruit potential:** **Medium**. High demand but high data bar.
- **Target journals:** *Journal of Finance*, *Journal of Monetary Economics*, *Journal of Money, Credit and Banking*.
- **Realistic timeline to submission:** 8-10 months.

## 6. Key Papers (6 foundational papers)
1. **Fernández-Villaverde et al. (2024)**, "Central Bank Digital Currency: Central Banking for All?", *Review of Economic Studies*.
   Role: **Seminal/Theoretical** — Explores the disintermediation threat and the "Equivalence Result" (monetary neutrality).
   Identification: Theoretical DSGE model.
   Strength: Sets the benchmark for neutrality. Weakness: Assumes frictionless markets.
2. **Ahnert et al. (2024)**, "Digital Currencies and Bank Platform Competition", *Journal of Financial Economics*.
   Role: **Competition Focus** — Analyzes how CBDC affects bank market power.
3. **Niepelt, D. (2024)**, "CBDC and Banks", *Journal of Money, Credit and Banking*.
   Role: **Monetary Policy Transmission** — Focuses on the "Equivalence" conditions.
4. **Burlon et al. (2024)**, "The optimal amount of CBDC", *Journal of Monetary Economics*.
   Role: **Trade-off Analysis** — Theoretical model on credit supply constraints.
5. **Kogan et al. (2024)**, "Speculative Dynamics in Cryptocurrency Markets", *Working Paper*.
   Role: **Retail Sentiment** — Contrast between crypto and CBDC demand.
6. **BIS (2024)**, "CBDCs in emerging market economies", *BIS Papers*.
   Role: **Policy/Empirical Survey** — Provides the most up-to-date data on pilots.

## 7. Recommendation
- **GO (Blue Ocean path):** Focus on **Empirical Evidence** from the e-CNY or India pilot using Staggered DiD. Theoretical work is too crowded.
- **Main risk:** Data access to city-level CBDC adoption metrics.
- **Suggested next step:** Focus on finding a proxy for e-CNY adoption (e.g., search volume or app downloads) if official data is restricted.

## 8. Project Files
- 📁 Topic folder: `research/cbdc-neutrality-banking/`
- 📄 Report: `reports/scout_niche_check.md`
- 📚 References appended to: `references.bib`

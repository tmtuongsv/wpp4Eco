# Gap Map Report: CBDC Neutrality & Banking

## Key Papers Dissection

### Paper 1: Fernández-Villaverde et al. (2024), "Central Bank Digital Currency: Central Banking for All?"
- **Research question:** Does the introduction of a CBDC lead to the central bank monopolizing deposits, and what happens to maturity transformation?
- **Identification:** Theoretical Diamond-Dybvig style DSGE model. Key assumption: The central bank cannot invest directly in long-term projects and relies on investment banks.
- **Data:** Theoretical framework.
- **Main finding:** An “Equivalence Result” holds under normal times, but during a panic, the CBDC's rigid contract deters runs. Consequently, it acts as a deposit monopolist, attracting all deposits away from commercial banks and threatening maturity transformation.
- **Stated limitations/future directions:** Real-world frictions (e.g., imperfect competition, heterogenous bank types) could break the equivalence result. Empirical validation of the deposit flight mechanism is needed.

### Paper 2: Ahnert et al. (2024), "Digital Currencies and Bank Platform Competition"
- **Research question:** How does a CBDC alter bank market power and the provision of financial services?
- **Identification:** Industrial organization model of banking with two-sided platforms. Key assumption: Banks provide unobservable synergies between deposit-taking and lending.
- **Data:** Theoretical framework.
- **Main finding:** A CBDC curtails banks' market power, forcing them to raise deposit rates. However, it also reduces their incentives to invest in platform quality, which can ultimately lower credit supply and harm financial inclusion.
- **Stated limitations/future directions:** Future work should examine how these dynamics differ in emerging markets where bank platform quality and financial inclusion are initially low.

### Paper 3: Niepelt (2024), "CBDC and Banks"
- **Research question:** What are the macroeconomic consequences of issuing retail CBDC against the backdrop of a reserve-tier monetary system?
- **Identification:** Macroeconomic general equilibrium model. Key assumption: The central bank can effectively recycle CBDC inflows back to commercial banks via wholesale funding frictionlessly.
- **Data:** Theoretical framework/calibrated macro models.
- **Main finding:** The substitution of bank deposits for CBDC can be perfectly neutral for credit and investment if pass-through funding is frictionless ("Macroeconomic Equivalence").
- **Stated limitations/future directions:** The model abstracts from political economy constraints or collateral ceilings that might prevent the central bank from acting as a massive wholesale lender.

## Cross-Paper Analysis
- **Common identification challenges:** All three papers are predominantly theoretical and rely on strong assumptions (e.g., frictionless wholesale funding, perfect rationality during panics).
- **Conflicting findings:** While Niepelt suggests neutrality via central bank liquidity recycling, Fernández-Villaverde and Ahnert highlight severe risks to maturity transformation and platform quality that break this neutrality.
- **Unexplored dimensions:** Empirical evidence on how banks *actually* react to CBDC pilots in real-time. Do they increase deposit rates immediately? Does lending contract across the board, or only for certain types of banks?

## Identified Gaps

### 🟢 Gap 1: CBDC Pilot Impact on Bank Deposit Rates — [Type: Empirical Extension]
- **Description:** Testing Ahnert et al.'s theoretical prediction that CBDC introduction forces banks to raise deposit rates to retain funding.
- **Why it exists:** Previous lack of data. Now, staggered rollouts of e-CNY (China) or the Digital Rupee (India) provide natural experiments.
- **Identification path:** Staggered Difference-in-Differences taking advantage of pilot city announcements.
- **Data needed:** Monthly bank branch-level deposit rates and pilot city timelines.
- **Value if solved:** Provides the first empirical test of the CBDC bank competition channel.
- **Required skills:** Panel DiD econometrics, data scraping for historical deposit rates.

### 🟡 Gap 2: Heterogeneous Disintermediation Effects — [Type: Heterogeneity]
- **Description:** Do small regional banks suffer more deposit flight and credit contraction than large state-owned banks when a CBDC is introduced?
- **Why it exists:** Theoretical models (like Fernández-Villaverde) treat the banking sector as homogenous. In reality, large banks might intermediate CBDC effectively, while small banks suffer.
- **Identification path:** Triple-Differences (DiD-in-DiD) comparing pilot vs. non-pilot cities, interacted with bank size/type.
- **Data needed:** Bank-level balance sheet data for commercial and rural banks in the pilot country (e.g., Wind database for China).
- **Value if solved:** High policy relevance for central banks designing CBDC tiering systems and holding limits.
- **Required skills:** Advanced panel data econometrics, bank balance sheet analysis.

### 🔴 Gap 3: Validating the Central Bank Funding Recycling Constraint — [Type: Mechanism]
- **Description:** Empirically testing Niepelt's "Equivalence" by measuring if the central bank actually increases wholesale lending to offset retail CBDC adoption.
- **Why it exists:** Very difficult to observe the direct routing of funds in an aggregate CBDC system without central bank micro-data.
- **Identification path:** Structural Vector Autoregression (SVAR) with high-frequency central bank balance sheet data.
- **Data needed:** Daily central bank liquidity operations (e.g., MLF/SLF in China) and CBDC issuance stats.
- **Value if solved:** Directly proves or disproves the foundational CBDC neutrality hypothesis.
- **Required skills:** Time-series macroeconometrics.

## Recommendation
- **Priority gap:** **Gap #2 (🟡 Heterogeneous Disintermediation Effects)** — Highly publishable because it directly addresses policymakers' biggest fear (small bank failure) using empirical data, moving beyond the saturated theoretical literature.
- **Suggested identification strategy:** Staggered Difference-in-Differences combined with Bank Size Heterogeneity analysis.

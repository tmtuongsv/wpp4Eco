# Gap Map Report: Global Green Growth

## Key Papers Dissection

### Paper 1: Aghion et al. (2016), JPE
- **Research question:** Does environmental policy (specifically carbon/fuel taxes) redirect R&D/innovation towards clean technologies in the automotive industry, and how does historical path dependency affect this transition?
- **Identification:** Regresses clean vs. dirty patent counts on tax-inclusive fuel prices faced by firms (calculated by weighting country-level fuel prices based on the firm's historical geographic market exposure). Controls for firm-level fixed effects, historical firm patent stocks (to capture path dependency), and country-level patent stocks (to capture knowledge spillovers).
- **Data:** Firm-level panel data. Patent data from PATSTAT (80,000+ patents across 3,400+ firms in 80 countries, 1965–2005) merged with Orbis for financials and country-level fuel prices/taxes.
- **Main finding:** Clean innovation responds strongly to tax incentives (a 10% increase in fuel price increases clean patents by 10% and decreases dirty patents by 5%). Path dependency is highly powerful: firms with a history of dirty innovation tend to continue innovating in dirty tech. Overcoming this inertia requires significant policy intervention.
- **Stated limitations/future directions:** Relies on fuel prices as a proxy for carbon tax (which might be contaminated by non-policy oil market factors); patent data is a proxy and may miss non-patentable process innovations; micro-study restricted to a single sector (automobiles).

### Paper 2: Calel & Dechezleprêtre (2016), REStat
- **Research question:** Does the European Union Emissions Trading Scheme (EU ETS) have a causal impact on low-carbon innovation at the firm level?
- **Identification:** Difference-in-Differences combined with Propensity Score Matching (PSM-DiD). They match EU ETS regulated installations with very similar unregulated installations (based on pre-treatment sector, country, and size) and compare their post-2005 low-carbon patenting.
- **Data:** Installation/firm-level panel data. Covers EU ETS matching data, matching ~5,500 EU ETS installations (representing over 3,000 firms) with ~5,500 non-regulated control installations (from similar sectors/countries), using patent data from PATSTAT (1995–2009).
- **Main finding:** The EU ETS caused a significant increase (about 10%) in low-carbon patenting among regulated firms, representing an additional ~362 low-carbon patents. It did *not* crowd out innovation in other areas.
- **Stated limitations/future directions:** Matching is based on observables, so unobserved firm characteristics might still drive patenting trends; only covers the early phases of the EU ETS (Phase I and early Phase II); patenting is a proxy and may miss low-carbon processes that are kept as trade secrets.

### Paper 3: Dechezleprêtre, Perkins & Neumayer (2015), Research Policy
- **Research question:** How do environmental regulations in inventor and recipient countries affect the cross-border transfer/diffusion of green technology (specifically automobile patents)?
- **Identification:** Bilateral country-pair gravity-style panel data regression. Regresses non-resident patent filings of green auto tech from country $i$ to country $j$ on the environmental policy stringency (EPS) of country $j$, the EPS of country $i$, and their "regulatory distance" (the absolute difference between their EPS).
- **Data:** Cross-country panel of 28 countries (mostly OECD), 1992–2007. Patent transfer data from PATSTAT, environmental regulation measured by emission standards for automobiles.
- **Main finding:** Technology transfer (patent inflows) is primarily driven by "regulatory distance." A country is more likely to receive patents from inventors whose domestic regulatory standards are highly similar ("close") to its own. Absolute regulation stringency matters, but regulatory alignment is far more critical for green technology diffusion.
- **Stated limitations/future directions:** Mostly limited to OECD countries with high-quality standards; non-resident patent filing is a proxy for transfer (might reflect legal protection strategies rather than physical technology transfer); ignores other environmental sectors beyond automobiles.

---

## Cross-Paper Analysis
- **Common identification challenges:**
  1. *Policy Endogeneity:* Environmental regulations are not randomly assigned. Governments pass green policies based on domestic lobbying, economic performance, and green capabilities, which directly affect green innovation, causing self-selection bias.
  2. *Measurement of Green Innovation:* All three papers rely on patent data (PATSTAT). Patents are highly standardized, but they only reflect patentable innovations, leaving out non-patented process improvements, organizational changes, or technology adoption without patenting.
  3. *Unobserved Policy Bundling:* Environmental policies are often implemented in packages (e.g., R&D subsidies, standards, and carbon taxes together), making it difficult to isolate the causal effect of a single policy tool.
- **Conflicting findings:**
  - While Aghion et al. and Calel & Dechezleprêtre show that local regulations drive local innovation, Dechezleprêtre et al. highlight that for international diffusion, domestic regulation *alone* is not enough—alignment with the source country's standard is key.
- **Unexplored dimensions:**
  - All three papers focus heavily on OECD economies. The dynamics of green growth in **developing countries**—which rely heavily on importing green technology rather than generating brand-new patents—are left unaddressed. Specifically, how does the regulatory distance between developing nations (e.g., ASEAN) and major green technology inventors (OECD) affect green technology transfer and subsequent green economic growth?

---

## Identified Gaps

### 🟢 Gap 1: ASEAN-OECD Green Tech Transfer & Regulatory Distance — [Type: Extension & Heterogeneity]
- **Description:** Extending Dechezleprêtre et al. (2015) to developing countries in Southeast Asia (ASEAN). This gap examines how the environmental regulatory distance between ASEAN countries and major green-innovating OECD nations affects the bilateral transfer of green patents (non-resident filings) into ASEAN.
- **Why it exists:** Previous studies lacked consistent environmental policy indices for developing countries. Today, this can be addressed by combining the expanded OECD Environmental Policy Stringency (EPS) database or constructing custom policy stringency indicators using the Grantham Research Institute's "Climate Change Laws of the World" database.
- **Identification path:** A gravity-style bilateral panel data regression using Poisson Pseudo-Maximum Likelihood (PPML). The model controls for origin country-year fixed effects, destination country-year fixed effects, and country-pair fixed effects to isolate the effect of "regulatory distance" from general macroeconomic shocks and unobserved country characteristics.
- **Data needed:** Bilateral green patent filings from WIPO/PATSTAT, climate policy indicators from "Climate Change Laws of the World" database, and macroeconomic controls from Penn World Table.
- **Value if solved:** Provides clear empirical evidence on how developing countries can attract clean technology by aligning their standards with major innovating partners (North-South technology diffusion).
- **Required skills:** Gravity model estimation (PPML), international patent database manipulation, policy indicator indexing.

### 🟡 Gap 2: Green FDI as a Conduit for Clean Tech Transfer — [Type: Mechanism & Heterogeneity]
- **Description:** Investigating whether Greenfield Foreign Direct Investment (FDI) in green sectors (e.g., renewable energy, electric vehicle manufacturing) serves as a key conduit for clean technology transfer and green productivity spillovers in developing countries, and how domestic environmental regulations moderate this transmission.
- **Why it exists:** Most studies treat all FDI as homogenous and fail to distinguish specialized "Green FDI" from general FDI. Furthermore, the spillover mechanisms of green FDI on local firms' green capabilities remain under-explored due to data limitations.
- **Identification path:** An Instrumental Variables (IV) approach to address the endogeneity of green FDI. Green FDI can be instrumented using historical bilateral investment treaties (BITs) with environmental provisions or geopolitical alignment (e.g., UN General Assembly voting alignment).
- **Data needed:** Project-level Greenfield FDI data from Financial Times *fDi Markets* or UNCTAD, domestic green patents from WIPO, and green productivity indices from OECD.
- **Value if solved:** Helps governments design targeted FDI incentives to attract clean technology and maximize domestic knowledge spillovers.
- **Required skills:** 2SLS panel data econometrics, spatial/network analysis, FDI data cleaning.

### 🔴 Gap 3: Evaluating CBAM's Spillovers on Trading Partners' Green Tech Capabilities — [Type: Methodological & Mechanism]
- **Description:** Evaluating the causal impact of the European Union's Carbon Border Adjustment Mechanism (CBAM) pilot phase (since 2023) on firm-level green technology innovation and decarbonization efforts in exporting developing countries.
- **Why it exists:** CBAM is a brand-new policy shock. Current literature relies heavily on theoretical Computable General Equilibrium (CGE) simulations, leaving a complete empirical void on how exporting firms physically respond to carbon border tariffs.
- **Identification path:** A Staggered Difference-in-Differences (DiD) or Event Study design. The treatment group consists of firms/sectors in developing countries with high export exposure to the EU in CBAM-covered sectors (steel, cement, aluminum, fertilizer, electricity, hydrogen). The control group consists of similar firms exporting to non-EU markets or in non-CBAM sectors.
- **Data needed:** Firm-level customs/trade database merged with firm-level green patent data and corporate financial reports.
- **Value if solved:** A pioneering empirical study evaluating the global spillovers of unilateral climate policies on technology redirection in developing countries, with extremely high publication potential in top journals.
- **Required skills:** Staggered DiD with heterogeneous treatment effects (Callaway & Sant’Anna), handling massive firm-level customs and financial databases.

---

## Recommendation
- **Priority gap:** **Gap 1 (ASEAN-OECD Green Tech Transfer & Regulatory Distance)**
- **Reason:** It is a highly strategic "Quick Win." It builds directly upon the established gravity-style framework of Dechezleprêtre et al. (2015), is methodologically robust, and has highly accessible public data, making it feasible to complete within 3–4 months while maintaining a high chance of publication in Q1 journals like *Energy Economics* or *World Development*.
- **Suggested identification strategy:** Gravity-style bilateral panel regression using Poisson Pseudo-Maximum Likelihood (PPML) with country-pair, destination-year, and origin-year fixed effects, evaluating how standard alignment (regulatory distance) between ASEAN nations and major OECD innovators drives the inflow of low-carbon patent applications.

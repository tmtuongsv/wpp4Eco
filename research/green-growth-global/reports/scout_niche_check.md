# Niche Survey Report: Global Green Growth

## 1. Battlefield Map
- **Competition level:** Orange Ocean. High general interest in green growth, climate policies, and green technology, but cross-country causal analyses focusing on technology transfer and patenting in developing nations are under-explored, representing a valuable niche.
- **Trend:** Rising (Highly trending due to global commitments like COP, Paris Agreement, European Green Deal, and Carbon Border Adjustment Mechanisms - CBAM).
- **Recent top-5 journals presence:** Yes, high visibility in top journals (*American Economic Review* 2012, *Journal of Political Economy* 2016, *AEJ: Economic Policy* 2019). The bar for top-5 is exceptionally high and dominated by major research groups, but top-field journals (*JEEM*, *JAERE*, *Energy Economics*, *Research Policy*) offer excellent publishing opportunities.
- **Key groups/authors:**
    - Daron Acemoglu (MIT), Philippe Aghion (Collège de France, LSE), David Hémous (University of Zurich) — Seminal theoretical and empirical work on directed technical change.
    - Antoine Dechezleprêtre (OECD, LSE), Eric Neumayer (LSE), Richard Perkins (LSE) — Innovation and regulatory distance.
    - Michael Greenstone (Chicago) — Environmental regulation and industrial performance.
    - Raphael Calel (Georgetown) — Policy evaluations (EU ETS).

## 2. Identification Strategy Assessment
- **Core causal question:** Do national environmental regulations (e.g., carbon taxes, emission trading schemes, environmental standards) induce cross-border green technology transfer and sustainable growth?
- **Main endogeneity concern:**
    1. *Reverse Causality:* Countries experiencing faster green growth and institutional development are more likely to enact stringent environmental regulations.
    2. *Omitted Variable Bias:* Unobserved macroeconomic shocks, national technology trends, or changes in global fossil fuel prices can simultaneously affect regulation and economic growth.
- **Feasible strategy:**
    - **Difference-in-Differences (DiD) / Staggered DiD:** Evaluating specific policy rollouts (e.g., EU ETS in 2005, country-specific carbon taxes) by comparing regulated firms/countries to matched unregulated controls.
    - **Synthetic Control Method (SCM):** Evaluating country-level policy impacts (like Sweden's 1991 carbon tax) by synthesizing a control country from non-adopters.
    - **Instrumental Variables (IV):** Leveraging geographical/meteorological potential (e.g., wind/solar potential, climate conditions) or historical political shocks as exogenous instruments for environmental policy stringency or green investment.
- **Data required:** Country-industry-year panel data containing green patent applications, carbon intensity of GDP, macroeconomic control variables, and regulation indices.
- **Verdict:** 🟢 GO (with CAUTION). Naive cross-country OLS panel regressions are a NO-GO due to severe endogeneity. However, using quasi-experimental designs (DiD, SCM, or IV) on specific regulatory shocks provides a clear and publishing-viable path.

## 3. Data Feasibility
- **Primary data source:**
    1. **OECD Green Growth Indicators Database:** Contains green productivity, environmental policy stringency index (EPS), and green technology indicators.
    2. **WIPO IPC Green Inventory / PATSTAT:** For identifying green patent counts and cross-border patent transfers.
    3. **Penn World Table (PWT):** For standard macroeconomic control variables (GDP per capita, physical capital, human capital, labor force).
    4. **World Bank WDI:** For greenhouse gas emissions, FDI inflows, and institutional quality metrics.
- **Publicly available:** Yes. OECD, PWT, and WDI are fully open-access. Patent data can be extracted from open sources like Google Patents, Espacenet, or WIPO Green.
- **Estimated collection time:** 2–3 weeks.
- **Key data limitations:** Environmental Policy Stringency (EPS) index is mostly limited to OECD and major emerging countries. Patent data has a standard 18-month publication lag and requires careful cleaning to extract geographical patterns.

## 4. Competence Assessment
- **Software needed:** R or Stata (preferred for panel econometrics and causal inference). Python is useful for cleaning large patent datasets.
- **Econometric methods to master:**
    - Two-Way Fixed Effects (TWFE) and staggered DiD (Callaway & Sant’Anna, 2021).
    - Synthetic Control Method (SCM).
    - System GMM (for dynamic panels when instruments are weak).
    - Instrumental Variables (2SLS).
- **Estimated ramp-up time:** 4–6 weeks.
- **Feasibility:** High.

## 5. Publishing Risk
- **Low-hanging fruit potential:** Yes, if focusing on a specific regional context (e.g., the impact of CBAM on developing countries, or the role of regulatory distance in ASEAN) rather than a general global correlation.
- **Target journals:** *Energy Economics* (Q1), *Journal of Environmental Economics and Management (JEEM)* (Q1), *Research Policy* (Q1), *World Development* (Q1).
- **Realistic timeline to submission:** 6–8 months.

## 6. Key Papers (6 foundational papers)
1. **Acemoglu et al. (2012), AER.** "The environment and directed technical change".
   - *Role:* Seminal Theoretical.
   - *Core Question & Strategy:* How does endogenous technical change affect the transition to clean technologies? Employs a multi-sector endogenous growth model.
   - *Strengths:* Provides the foundational economic rationale for dual policy intervention (carbon taxes + research subsidies).
   - *Weaknesses:* Strictly theoretical; highly stylized; relies on parameters (substitutability of clean vs. dirty inputs) that are difficult to estimate empirically.
   - *PDF:* [✅ Downloaded/Available via NBER/MIT Working Paper](https://economics.mit.edu/sites/default/files/publications/The%20Environment%20and%20Directed%20Technical%20Change.pdf)

2. **Aghion et al. (2016), JPE.** "Carbon taxes, path dependency, and directed technical change: Evidence from the auto industry".
   - *Role:* Empirical / Seminal.
   - *Core Question & Strategy:* Does policy redirect innovation in the automotive sector? Uses firm-level panel data of patenting and regresses it on fuel prices (proxy for carbon tax) and the firm's history of innovation.
   - *Strengths:* Incorporates path dependency directly; utilizes a massive global patent database (PATSTAT).
   - *Weaknesses:* Uses fuel prices as a proxy for policy, which may conflate non-policy oil shocks.
   - *PDF:* [✅ Downloaded/Available via LSE/NBER](https://cep.lse.ac.uk/pubs/download/dp1171.pdf)

3. **Calel & Dechezleprêtre (2016), Review of Economics and Statistics.** "Environmental policy and directed technological change: evidence from the European carbon market".
   - *Role:* Empirical / Methodology.
   - *Core Question & Strategy:* What is the causal impact of the EU ETS on low-carbon patenting? Combines Difference-in-Differences with Propensity Score Matching (PSM-DiD) at the firm/installation level.
   - *Strengths:* Extremely clean control group through matching, isolating the policy effect from general macroeconomic trends.
   - *Weaknesses:* Patenting is a proxy for innovation and may miss process innovations that are kept as trade secrets.
   - *PDF:* [✅ Downloaded/Available via LSE](https://cep.lse.ac.uk/pubs/download/dp1156.pdf)

4. **Andersson (2019), AEJ: Economic Policy.** "Carbon taxes and CO2 emissions: Sweden as a Case Study".
   - *Role:* Empirical / Case Study.
   - *Core Question & Strategy:* What is the causal impact of Sweden's 1991 carbon tax on CO2 emissions and GDP? Employs the Synthetic Control Method (SCM) comparing Sweden to a synthetic counterfactual built from other OECD nations.
   - *Strengths:* Excellent empirical proof that carbon taxes can decouple emissions from GDP growth without harming the economy.
   - *Weaknesses:* SCM is limited to a single country case study; results may not generalize easily to developing countries.
   - *PDF:* [✅ Downloaded/Available via Uppsala University](https://www.diva-portal.org/smash/get/diva2:1316279/FULLTEXT01.pdf)

5. **Dechezleprêtre, Perkins & Neumayer (2015), Research Policy.** "Environmental regulation and the cross-border diffusion of new technology: Evidence from automobile patents".
   - *Role:* Empirical / Literature Foundation.
   - *Core Question & Strategy:* How does environmental regulation affect the international transfer of green technology? Uses bilateral country-pair panel data of patent filings and measures the effect of "regulatory distance".
   - *Strengths:* Introduces the critical concept of "regulatory distance," showing that standard alignment is more important for technology transfer than absolute regulation stringency.
   - *Weaknesses:* Relies on non-resident patent filings as a proxy for transfer, which might reflect strategic patenting rather than actual technology deployment.
   - *PDF:* [✅ Downloaded/Available via LSE](https://eprints.lse.ac.uk/60456/1/__lse.ac.uk_storage_LIBRARY_Secondary_libfile_shared_repository_Content_Neumayer%2C%20E_Environmental%20regulation%20cross-border%20diffusion_Neumayer_Environmental%20regulation_2015.pdf)

6. **Hallegatte et al. (2011), World Bank Policy Research WP.** "From growth to green growth: a framework".
   - *Role:* Survey / Framework.
   - *Core Question & Strategy:* How can environmental policies be integrated into macroeconomic growth frameworks? Synthesizes economic theory with policy design.
   - *Strengths:* Highly cited, structured, and comprehensive conceptual policy framework.
   - *Weaknesses:* Conceptual and descriptive; lacks empirical testing.
   - *PDF:* [✅ Downloaded/Available via World Bank](https://documents1.worldbank.org/curated/en/782291468161358963/pdf/WPS5872.pdf)

## 7. Recommendation
- **GO (with CAUTION)**: The general concept of "global green growth" is too broad and prone to severe endogeneity. However, narrowing it down to a specific regional or bilateral framework is highly promising.
- **Main risk:** Accessing consistent environmental policy metrics for developing countries, as well as cleaning patent data.
- **Suggested next step:** Focus on a specific, publishing-viable micro-gap: *"How does the environmental regulatory distance between developing ASEAN countries and major OECD trade partners affect green FDI inflows and green patent transfers?"*
- Use the `/gap_map` command (Skill **econ-position**) to analyze three of these key papers (2, 3, 5) and carve out the exact positioning for this project.

## 8. Project Files
- 📁 Topic folder: `research/green-growth-global/`
- 📄 Report: `reports/scout_niche_check.md`
- 📚 References appended to: `references.bib`

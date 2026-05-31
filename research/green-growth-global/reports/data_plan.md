# Data Plan: Green Finance and the Direction of Technological Progress: Cross-Country Evidence on Low-Carbon Patenting in Emerging Markets

> **Project:** Global Green Growth  
> **Phase:** 3/6 (Data Plan)  
> **Status:** ✅ Completed  
> **Language:** English

---

## 1. Data Requirements

To estimate dynamic panel System GMM and non-linear Panel Threshold regression models to address our core research questions, the macro-level country-year dataset is structured as follows:

| Variable Name | Symbol | Econometric Definition | Role | Unit | Source |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Patents (Total)** | `pat_tot` | Annual count of resident and non-resident green patent applications filed in the recipient country, identified via WIPO's IPC Green Inventory codes. | Dependent | Count | **WIPO IP Statistics Data Center / PATSTAT** |
| **Invention Patents** | `pat_inv` | Count of green invention patent applications (proxying breakthrough innovation at the technology frontier). | Dependent | Count | **WIPO IP Statistics Data Center / PATSTAT** |
| **Utility Patents** | `pat_ut` | Count of green utility model/patent applications (proxying incremental adaptive innovation and localization). | Dependent | Count | **WIPO / PATSTAT** |
| **Green Bonds** | `gb` | Total annual volume of national green bond issuances (both public and private issuers). | Primary Independent | Million USD | **Climate Bonds Initiative (CBI) Data Center** |
| **Climate Finance** | `cf` | Total annual climate-related development finance inflows (including ODA and OOF from bilateral and multilateral donors). | Alternative Independent | Million USD | **OECD DAC Climate Finance Database** |
| **Institutional Quality** | `inst` | Institutional quality index, constructed as the average of the Regulatory Quality and Rule of Law estimates. | Moderator / Threshold | Index (-2.5 to 2.5) | **World Bank Worldwide Governance Indicators (WGI)** |
| **Financial Depth** | `fd` | Domestic financial development and financial market depth index. | Moderator / Threshold | Index (0 to 1) | **IMF Financial Development Database** |
| **GDP per capita** | `gdppc` | Real GDP per capita adjusted for Purchasing Power Parity (PPP) to control for the level of economic development. | Control | Constant 2017 international $ | **World Bank WDI** (Series: `NY.GDP.PCAP.PP.KD`) |
| **R&D % GDP** | `rd` | Gross domestic expenditure on R&D as a percentage of GDP, proxying domestic technological absorptive capacity. | Control | % GDP | **World Bank WDI** (Series: `GB.XPD.RSDV.GD.ZS`) |
| **Trade Openness** | `trade` | Sum of exports and imports of goods and services as a percentage of GDP, proxying global trade integration. | Control | % GDP | **World Bank WDI** (Series: `NE.TRD.GNFS.ZS`) |
| **FDI Inflow** | `fdi` | Net foreign direct investment inflows as a percentage of GDP. | Control | % GDP | **World Bank WDI** (Series: `BX.KLT.DINV.WD.GD.ZS`) |
| **Environmental Policy**| `eps` | Absolute environmental policy and regulation performance index. | Control | Index (0 to 100) | **Yale Environmental Performance Index (EPI)** |

---

## 2. Data Sources & Access

| Data Source | Download URL / API | Format | Coverage | Download Instructions |
| :--- | :--- | :--- | :--- | :--- |
| **WIPO IP Statistics** | [WIPO IP Statistics Data Center](https://www3.wipo.int/ipstats/) | CSV / Excel | Global | Select "Patent applications by IPC class" $\rightarrow$ Filter by WIPO IPC Green Inventory codes (e.g., renewable energy Y02B, energy conservation Y02T, etc.) $\rightarrow$ Extract country-year panel table. |
| **Climate Bonds Initiative** | [Climate Bonds Initiative Interactive Data](https://www.climatebonds.net/cbi_data) | Excel | Global | Register an academic account at the CBI Portal $\rightarrow$ Download historical green bond issuance database aggregated at country-year level. |
| **OECD DAC** | [OECD.Stat - Climate Development Finance](https://stats.oecd.org/) | CSV / API | Aid recipients | Under "Development" $\rightarrow$ "Creditor Reporting System" $\rightarrow$ Filter by climate indicators ("Mitigation" and "Adaptation") $\rightarrow$ Export country-year actual disbursement flows. |
| **World Bank WGI** | [Worldwide Governance Indicators Portal](https://databank.worldbank.org/source/worldwide-governance-indicators) | API / Excel | 200+ countries | Load directly in Stata via `wbopendata` tool for series `PV.EST` (Rule of Law) and `RQ.EST` (Regulatory Quality). |
| **IMF FD Database** | [IMF Financial Development Index Database](https://data.imf.org/?sk=F803C3EE-A030-497C-A58D-41D17A69155D) | Excel / CSV | Global | Download global financial development database Excel sheet (`FD Index`). |
| **World Bank WDI** | [World Development Indicators Portal](https://databank.worldbank.org/source/world-development-indicators) | Stata API | Global | Retrieve directly in Stata: `wbopendata, indicator(NY.GDP.PCAP.PP.KD; GB.XPD.RSDV.GD.ZS; NE.TRD.GNFS.ZS; BX.KLT.DINV.WD.GD.ZS) clear`. |
| **Yale EPI** | [Yale Environmental Performance Index Downloads](https://epi.yale.edu/downloads) | Excel / CSV | Global | Download historical country-year macro environmental policy performance datasets. |

---

## 3. Data Pipeline

The data integration workflow is automated and managed via a series of R script files (`.R` files) located in the `code/` directory:

```
Raw Files (data/raw/) [Sacred - Read-Only]
  │
  ├── wipo_patents_raw.csv
  ├── cbi_green_bonds_raw.xlsx
  ├── oecd_climate_aid_raw.csv
  ├── imf_financial_dev_raw.xlsx
  └── yale_epi_raw.csv
  │
  ▼
[ 01_data_clean.R ] -> Import raw files, standardize names, encode missing values, save (.rds)
  │
  ▼
Cleaned Files (data/clean/)
  │
  ├── patents_clean.rds
  ├── green_bonds_clean.rds
  ├── climate_aid_clean.rds
  ├── wgi_clean.rds
  ├── yale_epi_clean.rds
  ├── imf_fd_clean.rds
  └── wdi_clean.rds
  │
  ▼
[ 02_merge.R ] -> Perform 1:1 merge using [iso3] and [year] keys via dplyr full_join
  │
  ▼
Merged Dataset (data/clean/merged_unprocessed.rds)
  │
  ▼
[ 03_create_variables.R ] -> Generate log variables, calculate group lags, construct interactions (gb * inst)
  │
  ▼
Intermediate Dataset (data/clean/analysis_vars.rds)
  │
  ▼
[ 04_sample_selection.R ] -> Filter 25 Emerging Markets (EMs) panel, winsorize outliers at 1% and 99%
  │
  ▼
[ FINAL ANALYSIS DATASET ] -> data/final/analysis_green_finance.rds, .dta & .csv
```

---

## 4. Scope & Sample Selection

*   **Unit of Observation:** Country-Year level.
*   **Data Structure:** Unbalanced Panel.
*   **Temporal Scope:** Period 2010–2024 (15 years - covering the active green finance era).
*   **Spatial Scope (Study Sample):** 35 major Emerging Markets (EMs) classified by MSCI and IMF:
    *   *Asia:* Vietnam, Indonesia, Thailand, Malaysia, Philippines, India, China, South Korea, Pakistan.
    *   *Latin America:* Brazil, Mexico, Chile, Colombia, Peru, Argentina.
    *   *Europe, Middle East & Africa:* Turkey, Poland, Romania, Greece, Hungary, Czech Republic, Saudi Arabia, UAE, South Africa, Egypt.
*   **Exclusion Criteria:**
    *   Exclude countries missing green patent or GDP data for more than 30% of the sample years.
    *   Exclude offshore tax havens showing skewed FDI patterns.

---

## 5. Reproducibility & Quality Control

1.  **Raw Data Integrity:** Never modify raw data files in `data/raw/` manually. All modifications are scripted in R.
2.  **Outlier Mitigation:** Winsorize green finance and macroeconomic controls at the 1st and 99th percentiles using a self-contained R winsorization function to absorb external extreme shocks.
3.  **Missing Value Standardization:** Standardize all sentinel values (e.g., `-999`) to R's system missing format (`NA`).
4.  **Master Script Automation:** Simply execute `Rscript code/00_master.R` in terminal to fully reproduce the entire pipeline from raw data ingestion to the final analysis dataset.

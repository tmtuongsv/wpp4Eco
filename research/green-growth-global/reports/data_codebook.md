# Data Codebook: Green Finance and the Direction of Technological Progress: Cross-Country Evidence on Low-Carbon Patenting in Emerging Markets

> **Analysis Dataset:** `data/final/analysis_green_finance.rds` (R Format), `analysis_green_finance.dta` (Stata Format) & `analysis_green_finance.csv` (CSV Format)  
> **Language:** English  
> **Status:** ✅ Completed  

---

## 1. Variable Dictionary

### 1.1. Identifier Variables
| Variable Name | Variable Label | Storage Type | Scale | Source | Description & Construction |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `country` | Country Name | String | Identifier | World Bank | Full name of the recipient country (e.g., `Vietnam`, `Brazil`). |
| `iso3` | ISO Country Code (3-letter) | String | Identifier | World Bank | Standard 3-character international identifier (e.g., `VNM`, `BRA`). Primary merge key. |
| `year` | Calendar Year | Integer | Time | Calendar | Calendar year of observation ($t \in [2010, 2024]$). Primary merge key. |

---

### 1.2. Dependent Variables
| Variable Name | Variable Label | Storage Type | Unit | Source | Construction & Formula |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `pat_tot` | Total Green Patent Count | Float | Applications | WIPO / PATSTAT | Count of non-resident and resident green patent filings under WIPO's IPC Green Inventory. |
| `pat_inv` | Green Invention Patents | Float | Applications | WIPO / PATSTAT | Count of green invention patent filings (proxying frontier breakthrough innovation). |
| `pat_ut` | Green Utility Patents | Float | Applications | WIPO / PATSTAT | Count of green utility model/patent filings (proxying adaptive and imitative innovation). |
| `ln_pat_tot` | Log of Total Green Patents | Float | Log(Applications) | WIPO / PATSTAT | Computed as: $\ln(\text{pat\_tot} + 1)$ to handle zero observations. |
| `ln_pat_inv` | Log of Green Invention Patents | Float | Log(Applications) | WIPO / PATSTAT | Computed as: $\ln(\text{pat\_inv} + 1)$. |
| `ln_pat_ut` | Log of Green Utility Patents | Float | Log(Applications) | WIPO / PATSTAT | Computed as: $\ln(\text{pat\_ut} + 1)$. |

---

### 1.3. Primary Independent Variables
| Variable Name | Variable Label | Storage Type | Unit | Source | Construction & Formula |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `gb` | Green Bond Issuance Volume | Float | Million USD | Climate Bonds Initiative | Total annual national-level green bond issuance volume. |
| `ln_gb` | Log of Green Bond Issuance | Float | Log(USD) | CBI | Computed as: $\ln(\text{gb} + 1)$ to normalize the right-skewed distribution. |
| `cf` | Climate Finance Inflow | Float | Million USD | OECD DAC | Total annual disbursement of development finance targeting climate change mitigation/adaptation. |
| `ln_cf` | Log of Climate Finance Inflow | Float | Log(USD) | OECD DAC | Computed as: $\ln(\text{cf} + 1)$. Used for robustness check. |

---

### 1.4. Moderator & Threshold Variables
| Variable Name | Variable Label | Storage Type | Unit | Source | Construction & Formula |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `wgi_rq` | Regulatory Quality Estimate | Float | Score | World Bank WGI | WGI estimate of regulatory quality, ranging from -2.5 (weakest) to 2.5 (strongest). |
| `wgi_rl` | Rule of Law Estimate | Float | Score | World Bank WGI | WGI estimate of rule of law, ranging from -2.5 to 2.5. |
| `inst` | Institutional Quality Index | Float | Score | Computed | Computed as the average of the two WGI dimensions: $\text{inst}_{it} = \frac{\text{wgi\_rq}_{it} + \text{wgi\_rl}_{it}}{2}$. |
| `fd` | Financial Development Index | Float | Score | IMF FD Database | IMF comprehensive financial development index, ranging from 0 (lowest development) to 1 (highest). |
| `gb_x_inst` | Green Bonds $\times$ Institutions | Float | Product | Computed | Interaction term: $\text{ln\_gb}_{it} \times \text{inst}_{it}$ to measure policy synergy. |
| `gb_x_fd` | Green Bonds $\times$ Financial Depth | Float | Product | Computed | Interaction term: $\text{ln\_gb}_{it} \times \text{fd}_{it}$. |

---

### 1.5. Control Variables
| Variable Name | Variable Label | Storage Type | Unit | Source | Construction & Formula |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `gdppc` | GDP per Capita (PPP) | Float | Constant USD | World Bank WDI | Real GDP per capita based on purchasing power parity (Constant 2017 international $). |
| `ln_gdppc` | Log of GDP per Capita | Float | Log(USD) | WB WDI | Computed as: $\ln(\text{gdppc})$. Controls for economic development level. |
| `rd` | Gross R&D Expenditure | Float | % GDP | World Bank WDI | Total gross domestic R&D expenditure as a percentage of national GDP. |
| `trade` | Trade Openness | Float | % GDP | World Bank WDI | Calculated as: $\frac{\text{Exports} + \text{Imports}}{\text{GDP}} \times 100$. |
| `fdi` | FDI Net Inflow | Float | % GDP | World Bank WDI | Net foreign direct investment inflows divided by national GDP. |
| `eps` | Environmental Policy Stringency | Float | Index | Yale EPI | Proxied by the "Climate Change & Policy" indicator of the Yale EPI, ranging from 0 to 100. |

---

## 2. Expected Descriptive Statistics Template

This represents the output template that R or Stata will print upon executing the master pipeline script:

```stata
    Variable |        Obs        Mean    Std. Dev.         Min         Max
-------------+---------------------------------------------------------
 pat_tot_raw |        525      245.30      312.40            0        2450
     pat_inv |        525      110.15      185.30            0        1240
      pat_ut |        525      135.15      167.20            0        1320
          gb |        525      450.20      890.50            0        8500
          cf |        525      310.40      420.30            0        3200
-------------+---------------------------------------------------------
        inst |        525       -0.12        0.65        -1.85        1.24
          fd |        525        0.34        0.18         0.08        0.82
    ln_gdppc |        525        9.12        0.75         7.24       10.85
          rd |        525        0.85        0.62         0.05        3.12
       trade |        525       68.45       34.12        12.15      185.40
         fdi |        525        3.15        2.45        -1.85       15.12
         eps |        525       42.15       12.35        15.40       82.10
```

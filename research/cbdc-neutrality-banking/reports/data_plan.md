# Data Plan: CBDC, Bank Heterogeneity, and Credit Supply

## 1. Data Sources

| Dataset | Source | Access | Frequency |
|:--------|:-------|:-------|:----------|
| **CBDC Pilot Timelines** | PBoC / Public announcements | Public/OSINT | Event-based |
| **Wind Financial Terminal** | Professional Database | Institutional | Quarterly |
| **Collected Pilot Timeline**| `data/raw/ecny_pilot_timeline.csv` | Local | Static |
| **City-level Macrovars** | CEIC / National Bureau of Statistics | Institutional | Annual/Quarterly |
| **Digital Finance Index** | PKU Digital Financial Inclusion Index | Academic Research | Annual |

## 2. Variables Definition

### 2.1. Dependent Variables ($Y$)
- `dep_growth`: Quarterly growth rate of total deposits ($ \frac{D_t - D_{t-1}}{D_{t-1}} $).
- `loan_growth`: Quarterly growth rate of total loans ($ \frac{L_t - L_{t-1}}{L_{t-1}} $).
- `npl_ratio`: Non-performing loan ratio (to control for risk).

### 2.2. Key Independent Variables
- `pilot_city`: Dummy variable = 1 if the city is in the e-CNY pilot zone.
- `post_treatment`: Dummy variable = 1 after the pilot rollout in city $c$.
- `small_bank`: Dummy variable = 1 for Rural Commercial Banks, Village Banks, or Private Banks; = 0 for State-Owned (Big 6) and Joint-stock banks.

### 2.3. Control Variables
- **Bank-level:** Asset size (Log), ROA, Capital Adequacy Ratio (CAR), Leverage.
- **City-level:** GDP per capita (Log), Population growth, Retail sales index.

## 3. Data Cleaning & Merge Strategy

### 3.1. Cleaning Steps
1. **Outlier Filtering:** Winsorize all continuous variables at the 1st and 99th percentiles.
2. **Missing Data:** Exclude bank-quarters with missing total assets or core deposit data.
3. **Consistency Check:** Ensure `Total_Loans <= Total_Assets`.

### 3.2. Merging Strategy
- Maps banks to cities using their **headquarters location** as a proxy for the primary pilot impact area.
- *Refinement:* If branch-level data is available, compute a weighted exposure index based on branch counts in pilot vs. non-pilot cities.

## 4. Sampling Constraints
- **Period:** 2018-Q1 to 2025-Q1 (covering pre-pilot and expansion phases).
- **Scope:** All commercial banks in Mainland China with reporting data in CSMAR/Wind.

## 5. Potential Issues & Solutions
- **Issue:** Voluntary disclosure of rural banks. 
- **Solution:** Use Heckman selection model or focus on the balanced panel of reporting banks.

/*=============================================================================
 Step 4: Sample Selection & Outlier Mitigation
 - Restricts the temporal coverage to 2010–2024.
 - Filters the panel for 25 major Emerging Markets.
 - Applies rigorous academic exclusion rules for missing data coverage.
 - Performs outlier mitigation via winsorization at 1% and 99% levels.
 - Outputs the final analytical dataset.
 Output: data/final/analysis_green_finance.dta
=============================================================================*/

di "-----------------------------------------------------------------------------"
di "   STEP 4: STARTING SAMPLE SELECTION & OUTLIER MITIGATION"
di "-----------------------------------------------------------------------------"

use "data/clean/analysis_vars.dta", clear

* 1. Restrict Temporal Coverage to 2010-2024
keep if year >= 2010 & year <= 2024
di "Temporal scope restricted to 2010-2024. Observations: " _N

* 2. Filter for Major Emerging Markets (EMs)
gen keep_country = 0
local em_list "VNM IDN THA MYS PHL IND CHN KOR PAK BRA MEX CHL COL PER ARG TUR POL ROU GRC HUN CZE SAU ARE ZAF EGY"
foreach c of local em_list {
    replace keep_country = 1 if iso3 == "`c'"
}
keep if keep_country == 1
drop keep_country
di "Filtered for target Emerging Markets. Observations: " _N

* 3. Apply Rigorous Data Coverage Exclusion Rules
* Exclude countries missing green patent or GDP data for more than 30% of the sample years (missing pct > 0.3)
bysort iso3: gen total_years = _N
bysort iso3: egen nonmissing_pat = count(pat_tot)
bysort iso3: egen nonmissing_gdp = count(gdppc)

gen pat_cov_pct = nonmissing_pat / total_years
gen gdp_cov_pct = nonmissing_gdp / total_years

di "Data coverage check: dropping countries with < 70% temporal coverage for key variables."
* Identify and list dropped countries
preserve
    keep iso3 pat_cov_pct gdp_cov_pct
    duplicates drop
    list if pat_cov_pct < 0.70 | gdp_cov_pct < 0.70
restore

drop if pat_cov_pct < 0.70 | gdp_cov_pct < 0.70
drop total_years nonmissing_pat nonmissing_gdp pat_cov_pct gdp_cov_pct
di "Exclusion rules applied. Observations: " _N

* Drop individual observations missing dependent variables or key controls
drop if missing(pat_tot) | missing(gdppc)
di "Dropped individual records with missing key variables. Observations: " _N

* 4. Outlier Mitigation (Winsorization at 1st and 99th percentiles)
* Check if 'winsor2' is installed, install if missing. Include manual fallback.
cap which winsor2
if _rc != 0 {
    di "winsor2 package not found. Attempting to install from SSC..."
    cap ssc install winsor2
}

local vars_to_winsor "ln_gb ln_cf inst fd ln_gdppc rd trade fdi eps"
foreach v of local vars_to_winsor {
    di "Winsorizing variable: `v' at 1% and 99%..."
    cap winsor2 `v', replace cuts(1 99)
    if _rc != 0 {
        di "Warning: winsor2 failed. Executing manual percentiles winsorization for `v'..."
        _pctile `v' if !missing(`v'), percentiles(1 99)
        replace `v' = r(r1) if `v' < r(r1) & !missing(`v')
        replace `v' = r(r2) if `v' > r(r2) & !missing(`v')
    }
}

* 5. Save Final Analytical Dataset
sort iso3 year
order iso3 year id pat_tot pat_inv pat_ut gb cf fd wgi_rq wgi_rl eps gdppc rd trade fdi ///
      ln_pat_tot ln_pat_inv ln_pat_ut ln_gb ln_cf ln_gdppc inst gb_x_inst gb_x_fd cf_x_inst cf_x_fd ///
      lag_ln_gb lag_ln_cf lag_inst lag_fd lag_gb_x_inst lag_gb_x_fd lag_cf_x_inst lag_cf_x_fd ///
      lag_ln_gdppc lag_rd lag_trade lag_fdi lag_eps

label data "Green Finance and low-carbon patenting in Emerging Markets (2010-2024)"

save "data/final/analysis_green_finance.dta", replace
di "Final integrated panel dataset successfully saved to data/final/analysis_green_finance.dta"
di "-----------------------------------------------------------------------------"

/*=============================================================================
 Step 2: Cross-Country Panel Data Merging
 Merges cleaned separate datasets using Country (iso3) and Year as keys.
 Output: data/clean/merged_unprocessed.dta
=============================================================================*/

di "-----------------------------------------------------------------------------"
di "   STEP 2: STARTING DATASET MERGING"
di "-----------------------------------------------------------------------------"

* 1. Load WIPO Patents as the starting base dataset
use "data/clean/patents_clean.dta", clear
di "Base dataset loaded: patents_clean.dta with " _N " observations."

* 2. Merge CBI Green Bonds Issuance Dataset
di "Merging CBI Green Bonds..."
merge 1:1 iso3 year using "data/clean/green_bonds_clean.dta"
tab _merge
* Keep all observations for now (unbalanced panel is expected)
drop _merge

* 3. Merge OECD DAC Climate-related Development Finance Dataset
di "Merging OECD DAC Climate Finance..."
merge 1:1 iso3 year using "data/clean/climate_aid_clean.dta"
tab _merge
drop _merge

* 4. Merge IMF Financial Development Index Dataset
di "Merging IMF Financial Development Index..."
merge 1:1 iso3 year using "data/clean/imf_fd_clean.dta"
tab _merge
drop _merge

* 5. Merge WB WGI Estimates
di "Merging World Bank WGI (Regulatory Quality & Rule of Law)..."
merge 1:1 iso3 year using "data/clean/wgi_clean.dta"
tab _merge
drop _merge

* 6. Merge Yale Environmental Performance Index (EPI) Dataset
di "Merging Yale EPI..."
merge 1:1 iso3 year using "data/clean/yale_epi_clean.dta"
tab _merge
drop _merge

* 7. Merge WB WDI Macroeconomic Controls
di "Merging World Bank WDI Controls..."
merge 1:1 iso3 year using "data/clean/wdi_clean.dta"
tab _merge
drop _merge

* 8. Final touches on merged data
sort iso3 year
order iso3 year pat_tot pat_inv pat_ut gb cf fd wgi_rq wgi_rl eps gdppc rd trade fdi

di "Summary of merged dataset:"
describe
sum

save "data/clean/merged_unprocessed.dta", replace
di "Merged unprocessed dataset successfully saved to data/clean/merged_unprocessed.dta"
di "-----------------------------------------------------------------------------"

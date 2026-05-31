/*=============================================================================
 Step 3: Variable Generation & Transformations
 - Standardizes missing financial flows (gb, cf) to 0.
 - Performs logarithmic transformations (ln(Y+1), ln(X+1), ln(GDP)).
 - Creates Composite Institutional Quality Index (inst).
 - Generates Interaction Terms (gb x inst, gb x fd).
 - Establishes panel structure and generates time lags (t-1).
 Output: data/clean/analysis_vars.dta
=============================================================================*/

di "-----------------------------------------------------------------------------"
di "   STEP 3: STARTING VARIABLE GENERATION"
di "-----------------------------------------------------------------------------"

use "data/clean/merged_unprocessed.dta", clear

* 1. Handle Missing Values in Green Finance Volumes
* Missing green bond issuances or climate finance inflows are standardly assumed to be zero (no issuance/disbursement) in EM panels.
recode gb (. = 0)
recode cf (. = 0)

* 2. Logarithmic Transformations
* Dependent Variables (Green Patent Counts)
gen ln_pat_tot = ln(pat_tot + 1)
gen ln_pat_inv = ln(pat_inv + 1)
gen ln_pat_ut  = ln(pat_ut + 1)

label var ln_pat_tot "Log (Total Green Patents + 1)"
label var ln_pat_inv "Log (Green Invention Patents + 1)"
label var ln_pat_ut  "Log (Green Utility Patents + 1)"

* Independent Variables (Green Finance Flows)
gen ln_gb = ln(gb + 1)
gen ln_cf = ln(cf + 1)

label var ln_gb "Log (Green Bond Issuance + 1)"
label var ln_cf "Log (Climate Finance Inflows + 1)"

* Macroeconomic Controls
gen ln_gdppc = ln(gdppc)
label var ln_gdppc "Log (GDP per capita PPP)"

* 3. Construct Composite Institutional Quality (inst)
* Average of World Bank WGI Regulatory Quality and Rule of Law
gen inst = (wgi_rq + wgi_rl) / 2
label var inst "Institutional Quality Index (WGI RQ & RL Average)"

* 4. Generate Interaction Terms (for moderation analysis)
gen gb_x_inst = ln_gb * inst
gen gb_x_fd   = ln_gb * fd
gen cf_x_inst = ln_cf * inst
gen cf_x_fd   = ln_cf * fd

label var gb_x_inst "Interaction: Log GB x Inst Quality"
label var gb_x_fd   "Interaction: Log GB x Fin Development"
label var cf_x_inst "Interaction: Log CF x Inst Quality"
label var cf_x_fd   "Interaction: Log CF x Fin Development"

* 5. Setup Panel Structure in Stata
* Since iso3 is string, we encode it to a numeric ID for panel estimation
encode iso3, gen(id)
xtset id year

* 6. Generate Explicit Lags (t-1) for Independent and Control Variables
* This is crucial to address endogeneity/simultaneity bias in panel models.
gen lag_ln_gb = L.ln_gb
gen lag_ln_cf = L.ln_cf
gen lag_inst  = L.inst
gen lag_fd    = L.fd

gen lag_gb_x_inst = L.gb_x_inst
gen lag_gb_x_fd   = L.gb_x_fd
gen lag_cf_x_inst = L.cf_x_inst
gen lag_cf_x_fd   = L.cf_x_fd

gen lag_ln_gdppc = L.ln_gdppc
gen lag_rd       = L.rd
gen lag_trade    = L.trade
gen lag_fdi      = L.fdi
gen lag_eps      = L.eps

label var lag_ln_gb "Lagged Log Green Bonds (t-1)"
label var lag_ln_cf "Lagged Log Climate Finance (t-1)"
label var lag_inst  "Lagged Inst Quality (t-1)"
label var lag_fd    "Lagged Fin Development (t-1)"
label var lag_gb_x_inst "Lagged Interaction GB x Inst (t-1)"
label var lag_gb_x_fd   "Lagged Interaction GB x FD (t-1)"
label var lag_cf_x_inst "Lagged Interaction CF x Inst (t-1)"
label var lag_cf_x_fd   "Lagged Interaction CF x FD (t-1)"
label var lag_ln_gdppc "Lagged Log GDP per capita (t-1)"
label var lag_rd       "Lagged R&D expenditure % GDP (t-1)"
label var lag_trade    "Lagged Trade Openness % GDP (t-1)"
label var lag_fdi      "Lagged FDI inflows % GDP (t-1)"
label var lag_eps      "Lagged Env Policy Stringency (t-1)"

di "Variables successfully generated. Panel set with " _N " observations."
xtset

save "data/clean/analysis_vars.dta", replace
di "Intermediate analytical dataset saved to data/clean/analysis_vars.dta"
di "-----------------------------------------------------------------------------"

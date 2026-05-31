# =============================================================================
#  Step 3: Variable Generation & Transformations (R Version)
#  - Standardizes missing financial flows (gb, cf) to 0.
#  - Performs logarithmic transformations (ln(Y+1), ln(X+1), ln(GDP)).
#  - Creates Composite Institutional Quality Index (inst).
#  - Generates Interaction Terms (gb x inst, gb x fd).
#  - Establishes panel structure and generates time lags (t-1).
#  Output: data/clean/analysis_vars.rds
# =============================================================================

cat("-----------------------------------------------------------------------------\n")
cat("   STEP 3: STARTING VARIABLE GENERATION\n")
cat("-----------------------------------------------------------------------------\n")

merged_unprocessed <- readRDS("data/clean/merged_unprocessed.rds")

analysis_df <- merged_unprocessed %>%
  # 1. Handle Missing Values in Green Finance Volumes
  # Replaces missing values (NA) with 0 since no recorded volume represents zero issuance/aid.
  mutate(
    gb = ifelse(is.na(gb), 0, gb),
    cf = ifelse(is.na(cf), 0, cf)
  ) %>%
  # 2. Logarithmic Transformations
  mutate(
    ln_pat_tot = log(pat_tot + 1),
    ln_pat_inv = log(pat_inv + 1),
    ln_pat_ut  = log(pat_ut + 1),
    ln_gb      = log(gb + 1),
    ln_cf      = log(cf + 1),
    ln_gdppc   = log(gdppc)
  ) %>%
  # 3. Construct Composite Institutional Quality (inst)
  mutate(
    inst = (wgi_rq + wgi_rl) / 2
  ) %>%
  # 4. Generate Interaction Terms (for moderation analysis)
  mutate(
    gb_x_inst = ln_gb * inst,
    gb_x_fd   = ln_gb * fd,
    cf_x_inst = ln_cf * inst,
    cf_x_fd   = ln_cf * fd
  ) %>%
  # 5. Setup Panel Lags (t-1)
  # Sort by country and year first, then lag within each country group
  arrange(iso3, year) %>%
  group_by(iso3) %>%
  mutate(
    lag_ln_gb      = lag(ln_gb, 1),
    lag_ln_cf      = lag(ln_cf, 1),
    lag_inst       = lag(inst, 1),
    lag_fd         = lag(fd, 1),
    lag_gb_x_inst  = lag(gb_x_inst, 1),
    lag_gb_x_fd    = lag(gb_x_fd, 1),
    lag_cf_x_inst  = lag(cf_x_inst, 1),
    lag_cf_x_fd    = lag(cf_x_fd, 1),
    lag_ln_gdppc   = lag(ln_gdppc, 1),
    lag_rd         = lag(rd, 1),
    lag_trade      = lag(trade, 1),
    lag_fdi        = lag(fdi, 1),
    lag_eps        = lag(eps, 1)
  ) %>%
  ungroup()

cat("Variables successfully generated. Total records:", nrow(analysis_df), "\n")
saveRDS(analysis_df, "data/clean/analysis_vars.rds")
cat("Intermediate analytical dataset saved to data/clean/analysis_vars.rds\n")
cat("-----------------------------------------------------------------------------\n")

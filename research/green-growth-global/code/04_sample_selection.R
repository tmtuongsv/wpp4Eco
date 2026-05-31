# =============================================================================
#  Step 4: Sample Selection & Outlier Mitigation (R Version)
#  - Restricts temporal coverage to 2010–2024.
#  - Filters the panel for 25 major Emerging Markets.
#  - Applies rigorous academic exclusion rules for missing data coverage.
#  - Performs outlier mitigation via winsorization at 1% and 99% levels.
#  - Outputs final analytical datasets (RDS & Stata DTA formats).
#  Output: data/final/analysis_green_finance.rds, data/final/analysis_green_finance.dta
# =============================================================================

cat("-----------------------------------------------------------------------------\n")
cat("   STEP 4: STARTING SAMPLE SELECTION & OUTLIER MITIGATION\n")
cat("-----------------------------------------------------------------------------\n")

analysis_df <- readRDS("data/clean/analysis_vars.rds")

# 1. Restrict Temporal Coverage to 2010-2024
df_filtered <- analysis_df %>%
  filter(year >= 2010 & year <= 2024)
cat("Temporal scope restricted to 2010-2024. Observations:", nrow(df_filtered), "\n")

# 2. Filter for Major Emerging Markets (EMs)
em_list <- c(
  "VNM", "IDN", "THA", "MYS", "PHL", "IND", "CHN", "KOR", "PAK", # Asia
  "BRA", "MEX", "CHL", "COL", "PER", "ARG",                     # Latin America
  "TUR", "POL", "ROU", "GRC", "HUN", "CZE", "SAU", "ARE", "ZAF", "EGY" # EME & Africa
)

df_filtered <- df_filtered %>%
  filter(iso3 %in% em_list)
cat("Filtered for target Emerging Markets. Observations:", nrow(df_filtered), "\n")

# 3. Apply Rigorous Data Coverage Exclusion Rules
# Exclude countries missing green patent or GDP data for more than 30% of their sample years (coverage < 70%)
df_filtered <- df_filtered %>%
  group_by(iso3) %>%
  mutate(
    total_years = n(),
    nonmissing_pat = sum(!is.na(pat_tot)),
    nonmissing_gdp = sum(!is.na(gdppc)),
    pat_cov_pct = nonmissing_pat / total_years,
    gdp_cov_pct = nonmissing_gdp / total_years
  ) %>%
  ungroup()

# Diagnostic printout of dropped countries
dropped_countries <- df_filtered %>%
  filter(pat_cov_pct < 0.70 | gdp_cov_pct < 0.70) %>%
  distinct(iso3, pat_cov_pct, gdp_cov_pct)

if (nrow(dropped_countries) > 0) {
  cat("Dropped countries due to < 70% data coverage:\n")
  print(dropped_countries)
} else {
  cat("No countries dropped due to temporal data coverage limit (< 70%).\n")
}

df_filtered <- df_filtered %>%
  filter(pat_cov_pct >= 0.70 & gdp_cov_pct >= 0.70) %>%
  select(-total_years, -nonmissing_pat, -nonmissing_gdp, -pat_cov_pct, -gdp_cov_pct)
cat("Exclusion rules applied. Observations:", nrow(df_filtered), "\n")

# Drop individual observations missing dependent variables or key controls
df_filtered <- df_filtered %>%
  filter(!is.na(pat_tot) & !is.na(gdppc))
cat("Dropped individual records with missing key variables. Observations:", nrow(df_filtered), "\n")

# 4. Outlier Mitigation (Winsorization at 1st and 99th percentiles)
# Self-contained R winsorization function to guarantee execution under any environment
winsorize <- function(x, fraction = 0.01) {
  if (all(is.na(x))) return(x)
  lim <- quantile(x, probs = c(fraction, 1 - fraction), na.rm = TRUE)
  x[x < lim[1]] <- lim[1]
  x[x > lim[2]] <- lim[2]
  return(x)
}

vars_to_winsor <- c("ln_gb", "ln_cf", "inst", "fd", "ln_gdppc", "rd", "trade", "fdi", "eps")
for (v in vars_to_winsor) {
  cat("Winsorizing variable: ", v, " at 1% and 99%...\n", sep = "")
  df_filtered[[v]] <- winsorize(df_filtered[[v]], fraction = 0.01)
}

# 5. Add Numeric Panel ID (equivalent to encode iso3 in Stata)
# Re-index based on final remaining countries
df_filtered <- df_filtered %>%
  mutate(id = as.integer(as.factor(iso3)))

# 6. Re-order Columns for Analytical Readiness
df_final <- df_filtered %>%
  arrange(iso3, year) %>%
  select(
    iso3, year, id, pat_tot, pat_inv, pat_ut, gb, cf, fd, wgi_rq, wgi_rl, eps, gdppc, rd, trade, fdi,
    ln_pat_tot, ln_pat_inv, ln_pat_ut, ln_gb, ln_cf, ln_gdppc, inst, gb_x_inst, gb_x_fd, cf_x_inst, cf_x_fd,
    lag_ln_gb, lag_ln_cf, lag_inst, lag_fd, lag_gb_x_inst, lag_gb_x_fd, lag_cf_x_inst, lag_cf_x_fd,
    lag_ln_gdppc, lag_rd, lag_trade, lag_fdi, lag_eps
  )

# 7. Save Final Datasets
# Save as native R RDS format
saveRDS(df_final, "data/final/analysis_green_finance.rds")
cat("Final integrated panel dataset successfully saved (R format) to: data/final/analysis_green_finance.rds\n")

# Save as Stata DTA format for cross-compatibility
write_dta(df_final, "data/final/analysis_green_finance.dta")
cat("Final integrated panel dataset successfully saved (Stata format) to: data/final/analysis_green_finance.dta\n")

# Save as CSV format for general usage
write_csv(df_final, "data/final/analysis_green_finance.csv")
cat("Final integrated panel dataset successfully saved (CSV format) to: data/final/analysis_green_finance.csv\n")
cat("-----------------------------------------------------------------------------\n")

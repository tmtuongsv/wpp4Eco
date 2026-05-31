# =============================================================================
#  Step 2: Cross-Country Panel Data Merging (R Version)
#  Merges cleaned separate datasets using Country (iso3) and Year as keys.
#  Output: data/clean/merged_unprocessed.rds
# =============================================================================

cat("-----------------------------------------------------------------------------\n")
cat("   STEP 2: STARTING DATASET MERGING\n")
cat("-----------------------------------------------------------------------------\n")

# 1. Read Base Patent Dataset
patents_clean <- readRDS("data/clean/patents_clean.rds")
cat("Base dataset loaded: patents_clean.rds with", nrow(patents_clean), "observations.\n")

# 2. Sequential Merges (using full_join to match Stata's default merge behavior)
cat("Merging CBI Green Bonds...\n")
green_bonds_clean <- readRDS("data/clean/green_bonds_clean.rds")
merged_df <- patents_clean %>%
  full_join(green_bonds_clean, by = c("iso3", "year"))

cat("Merging OECD DAC Climate Finance...\n")
climate_aid_clean <- readRDS("data/clean/climate_aid_clean.rds")
merged_df <- merged_df %>%
  full_join(climate_aid_clean, by = c("iso3", "year"))

cat("Merging IMF Financial Development Index...\n")
imf_fd_clean <- readRDS("data/clean/imf_fd_clean.rds")
merged_df <- merged_df %>%
  full_join(imf_fd_clean, by = c("iso3", "year"))

cat("Merging WB WGI (Regulatory Quality & Rule of Law)...\n")
wgi_clean <- readRDS("data/clean/wgi_clean.rds")
merged_df <- merged_df %>%
  full_join(wgi_clean, by = c("iso3", "year"))

cat("Merging Yale EPI...\n")
yale_epi_clean <- readRDS("data/clean/yale_epi_clean.rds")
merged_df <- merged_df %>%
  full_join(yale_epi_clean, by = c("iso3", "year"))

cat("Merging WB WDI Macroeconomic Controls...\n")
wdi_clean <- readRDS("data/clean/wdi_clean.rds")
merged_df <- merged_df %>%
  full_join(wdi_clean, by = c("iso3", "year"))

# 3. Final Ordering and Sorting
merged_df <- merged_df %>%
  arrange(iso3, year) %>%
  select(
    iso3, year, pat_tot, pat_inv, pat_ut, gb, cf, fd, wgi_rq, wgi_rl, eps, gdppc, rd, trade, fdi
  )

cat("Summary of merged dataset:\n")
print(glimpse(merged_df))
print(summary(merged_df))

# 4. Save merged unprocessed dataset
saveRDS(merged_df, "data/clean/merged_unprocessed.rds")
cat("Merged unprocessed dataset successfully saved to data/clean/merged_unprocessed.rds\n")
cat("-----------------------------------------------------------------------------\n")

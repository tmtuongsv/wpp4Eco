# =============================================================================
#  Step 1: Raw Data Cleaning & Standardization (R Version)
#  Ingests individual raw spreadsheets and outputs standardized .rds files.
#  Keys established for all files: iso3 [Character, ISO-3], year [Integer]
# =============================================================================

# Ensure clean directory exists
if (!dir.exists("data/clean")) {
  dir.create("data/clean", recursive = TRUE)
}

# -----------------------------------------------------------------------------
# 1. Clean WIPO Green Patent Dataset
# -----------------------------------------------------------------------------
cat("Cleaning WIPO Patent Data...\n")
patents_cleaned <- tryCatch({
  # Try reading Excel sheet
  df <- NULL
  if (file.exists("data/raw/wipo_patents_raw.xlsx")) {
    df <- read_excel("data/raw/wipo_patents_raw.xlsx", sheet = "Data")
  } else if (file.exists("data/raw/wipo_patents_raw.csv")) {
    df <- read_csv("data/raw/wipo_patents_raw.csv")
  }
  
  if (is.null(df)) stop("Raw WIPO patents file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = calendar_year,
      pat_tot = patent_total,
      pat_inv = patent_invention,
      pat_ut = patent_utility
    ) %>%
    mutate(
      year = as.integer(year),
      pat_tot = as.numeric(pat_tot),
      pat_inv = as.numeric(pat_inv),
      pat_ut = as.numeric(pat_ut)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, pat_tot, pat_inv, pat_ut)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning WIPO patents dataset: ", e$message)
})
saveRDS(patents_cleaned, "data/clean/patents_clean.rds")

# -----------------------------------------------------------------------------
# 2. Clean CBI Green Bonds Issuance Dataset
# -----------------------------------------------------------------------------
cat("Cleaning CBI Green Bonds...\n")
gb_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/cbi_green_bonds_raw.xlsx")) {
    df <- read_excel("data/raw/cbi_green_bonds_raw.xlsx", sheet = "Historical")
  } else if (file.exists("data/raw/cbi_green_bonds_raw.csv")) {
    df <- read_csv("data/raw/cbi_green_bonds_raw.csv")
  }
  
  if (is.null(df)) stop("Raw CBI Green Bonds file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = issuance_year,
      gb = volume_usd_m
    ) %>%
    mutate(
      year = as.integer(year),
      gb = as.numeric(gb)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, gb)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning CBI green bonds dataset: ", e$message)
})
saveRDS(gb_cleaned, "data/clean/green_bonds_clean.rds")

# -----------------------------------------------------------------------------
# 3. Clean OECD DAC Climate-related Development Finance Dataset
# -----------------------------------------------------------------------------
cat("Cleaning OECD DAC Climate Finance...\n")
cf_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/oecd_climate_aid_raw.csv")) {
    df <- read_csv("data/raw/oecd_climate_aid_raw.csv")
  }
  
  if (is.null(df)) stop("Raw OECD climate aid file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = recipient_iso3,
      year = year,
      cf = climate_disbursement
    ) %>%
    mutate(
      year = as.integer(year),
      cf = as.numeric(cf)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, cf)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning OECD climate aid dataset: ", e$message)
})
saveRDS(cf_cleaned, "data/clean/climate_aid_clean.rds")

# -----------------------------------------------------------------------------
# 4. Clean World Bank WGI and IMF FD Database
# -----------------------------------------------------------------------------
cat("Cleaning IMF Financial Development Index...\n")
fd_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/imf_financial_dev_raw.xlsx")) {
    df <- read_excel("data/raw/imf_financial_dev_raw.xlsx", sheet = "FD Index")
  } else if (file.exists("data/raw/imf_financial_dev_raw.csv")) {
    df <- read_csv("data/raw/imf_financial_dev_raw.csv")
  }
  
  if (is.null(df)) stop("Raw IMF financial development file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = year,
      fd = fd_index
    ) %>%
    mutate(
      year = as.integer(year),
      fd = as.numeric(fd)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, fd)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning IMF financial development dataset: ", e$message)
})
saveRDS(fd_cleaned, "data/clean/imf_fd_clean.rds")

# Clean WB WGI
cat("Cleaning WB WGI (Regulatory Quality & Rule of Law)...\n")
wgi_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/wb_wgi_raw.xlsx")) {
    df <- read_excel("data/raw/wb_wgi_raw.xlsx", sheet = "WGI")
  } else if (file.exists("data/raw/wb_wgi_raw.csv")) {
    df <- read_csv("data/raw/wb_wgi_raw.csv")
  }
  
  if (is.null(df)) stop("Raw WB WGI file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = year,
      wgi_rq = estimate_rq,
      wgi_rl = estimate_rl
    ) %>%
    mutate(
      year = as.integer(year),
      wgi_rq = as.numeric(wgi_rq),
      wgi_rl = as.numeric(wgi_rl)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, wgi_rq, wgi_rl)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning WB WGI dataset: ", e$message)
})
saveRDS(wgi_cleaned, "data/clean/wgi_clean.rds")

# -----------------------------------------------------------------------------
# 5. Clean World Bank WDI Controls & Yale EPI Dataset
# -----------------------------------------------------------------------------
cat("Cleaning Yale EPI Climate Policy Score...\n")
epi_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/yale_epi_raw.xlsx")) {
    df <- read_excel("data/raw/yale_epi_raw.xlsx", sheet = "EPI_Data")
  } else if (file.exists("data/raw/yale_epi_raw.csv")) {
    df <- read_csv("data/raw/yale_epi_raw.csv")
  }
  
  if (is.null(df)) stop("Raw Yale EPI file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = year,
      eps = climate_policy_score
    ) %>%
    mutate(
      year = as.integer(year),
      eps = as.numeric(eps)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, eps)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning Yale EPI dataset: ", e$message)
})
saveRDS(epi_cleaned, "data/clean/yale_epi_clean.rds")

# Clean WB WDI Controls
cat("Cleaning World Bank WDI Macroeconomic Controls...\n")
wdi_cleaned <- tryCatch({
  df <- NULL
  if (file.exists("data/raw/wb_wdi_raw.xlsx")) {
    df <- read_excel("data/raw/wb_wdi_raw.xlsx", sheet = "WDI")
  } else if (file.exists("data/raw/wb_wdi_raw.csv")) {
    df <- read_csv("data/raw/wb_wdi_raw.csv")
  }
  
  if (is.null(df)) stop("Raw WB WDI file not found")
  
  df_clean <- df %>%
    rename(
      iso3 = country_code,
      year = year,
      gdppc = gdp_pc_ppp,
      rd = rd_exp_gdp,
      trade = trade_gdp,
      fdi = fdi_gdp
    ) %>%
    mutate(
      year = as.integer(year),
      gdppc = as.numeric(gdppc),
      rd = as.numeric(rd),
      trade = as.numeric(trade),
      fdi = as.numeric(fdi)
    ) %>%
    filter(!is.na(iso3), !is.na(year)) %>%
    distinct(iso3, year, .keep_all = TRUE) %>%
    select(iso3, year, gdppc, rd, trade, fdi)
  
  df_clean
}, error = function(e) {
  stop("Error cleaning WB WDI dataset: ", e$message)
})
saveRDS(wdi_cleaned, "data/clean/wdi_clean.rds")

cat("Step 1: All raw datasets successfully cleaned and saved to data/clean/.\n")

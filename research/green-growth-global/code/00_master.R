# =============================================================================
#  Project: Green Finance and Directed Technical Change in Emerging Markets
#  Master Script: Orchestrates the entire data pipeline from raw to final analytical data
#  Author: Antigravity Economics Agent
#  Date: 2026-05-22
#  Software: R 4.0+
# =============================================================================

# 1. Clear Workspace Environment
rm(list = ls())

# 2. Configure Replication Seed
set.seed(888888)

# 3. Create Logs Directory and Start Execution Log
if (!dir.exists("data/final")) {
  dir.create("data/final", recursive = TRUE)
}

log_file <- file("data/final/data_pipeline_execution_R.log", open = "wt")
sink(log_file, type = "output")
sink(log_file, type = "message")

cat("=============================================================================\n")
cat("   STARTING DATA PREPROCESSING AND INTEGRATION PIPELINE (R VERSION)\n")
cat("=============================================================================\n\n")

# 4. Check & Install Required Packages
required_packages <- c("tidyverse", "readxl", "haven")
missing_packages <- required_packages[!(required_packages %in% installed.packages()[,"Package"])]

if (length(missing_packages) > 0) {
  cat("Installing missing packages: ", paste(missing_packages, collapse = ", "), "\n")
  install.packages(missing_packages, repos = "https://cloud.r-project.org")
}

# Load main libraries
library(tidyverse)
library(readxl)
library(haven)

# 5. Execute Pipeline Steps
cat("\n>>> STEP 0: DOWNLOADING AND COMPILING REAL-WORLD PANEL DATA...\n")
source("code/download_and_compile_data.R")

cat("\n>>> STEP 1: CLEANING SEPARATE RAW DATASETS...\n")
source("code/01_data_clean.R")

cat("\n>>> STEP 2: MERGING RAW DATASETS VIA COUNTRY-YEAR KEYS...\n")
source("code/02_merge.R")

cat("\n>>> STEP 3: CALCULATING LOGS, LAGS AND INTERACTION TERMS...\n")
source("code/03_create_variables.R")

cat("\n>>> STEP 4: PANEL COUNTRIES SELECTING AND WINSORIZING...\n")
source("code/04_sample_selection.R")

cat("\n=============================================================================\n")
cat("   PIPELINE SUCCESSFULLY COMPLETED!\n")
cat("   Final Integrated Panel Datasets:\n")
cat("     - R Format:   data/final/analysis_green_finance.rds\n")
cat("     - Stata DTA:  data/final/analysis_green_finance.dta\n")
cat("     - CSV Format: data/final/analysis_green_finance.csv\n")
cat("=============================================================================\n")

# Close sink logs
sink(type = "message")
sink(type = "output")
close(log_file)
cat("Pipeline executed successfully. Log saved to: data/final/data_pipeline_execution_R.log\n")

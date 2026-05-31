/*=============================================================================
 Project: Green Finance and Directed Technical Change in Emerging Markets
 Master Script: Orchestrates the entire data pipeline from raw to final analytical dta
 Author: Antigravity Economics Agent
 Date: 2026-05-22
 Software: Stata 17+
=============================================================================*/

clear all
macro drop _all
set more off
set logtype text

* 1. Define Project Paths (Relative to working directory)
* Stata relative path works if run from the project folder:
* cd "/Users/tmtuong/3may/wpp4Eco/research/green-growth-global"

* Create log file to capture the pipeline execution details
cap log close
log using "data/final/data_pipeline_execution.log", replace

di "============================================================================="
di "   STARTING DATA PREPROCESSING AND INTEGRATION PIPELINE"
di "============================================================================="

* 2. Set Random Number Seed for Replication (e.g. for bootstrapping thresholds)
set seed 888888

* 3. Execute Step 1: Ingestion & Individual Data Cleaning
di ""
di ">>> STEP 1: CLEANING SEPARATE RAW DATASETS..."
do "code/01_data_clean.do"

* 4. Execute Step 2: Cross-country Panel Data Merging
di ""
di ">>> STEP 2: MERGING RAW DATASETS VIA COUNTRY-YEAR KEYS..."
do "code/02_merge.do"

* 5. Execute Step 3: Transformation & Variable Generation
di ""
di ">>> STEP 3: CALCULATING LOGS, LAGS AND INTERACTION TERMS..."
do "code/03_create_variables.do"

* 6. Execute Step 4: Sample Selection & Outlier Mitigation
di ""
di ">>> STEP 4: PANEL COUNTRIES SELECTING AND WINSORIZING..."
do "code/04_sample_selection.do"

di ""
di "============================================================================="
di "   PIPELINE SUCCESSFULLY COMPLETED!"
di "   Final Integrated Panel Dataset: data/final/analysis_green_finance.dta"
di "============================================================================="

log close
exit

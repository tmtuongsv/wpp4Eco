---
name: data-code
skill_number: "11/20"
stage: DATA (4/4)
description: >
  Skill 11/20 — DATA Stage 4/4.
  Collects actual file names and column names from user before writing
  the R script. Produces a fully reproducible tidyverse/fixest-based
  cleaning script with no generic placeholders.
  Output: code/01_data_cleaning.R + data_4_code.md + _v.md.
  Call after Skill 10 (Pipeline).
dependencies:
  - reports/data_3_pipeline.md
next_skill: "12_estimand"
---

# Skill 11 — Data Code (Viết R script xử lý dữ liệu)

> **Skill 11/20** | Stage: DATA (4/4)
> ⏱ ~90 phút

---

## Nhiệm vụ duy nhất

**Dịch blueprint Pipeline thành R script hoàn chỉnh chạy được từ đầu đến cuối** — biến file raw thành `master_panel.csv` sẵn sàng cho hồi quy.

---

## Input bắt buộc

```
reports/data_3_pipeline.md
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Collect Actual File and Column Names

Before writing a single line of code, ask the user:

> *"Để viết code chính xác (không phải code mẫu với tên biến giả), tôi cần biết thông tin thực tế từ file data của bạn.*
>
> *Bạn đã tải data về `data/raw/` chưa? Nếu rồi, hãy cho tôi biết:*
>
> *1. Tên file chính xác (ví dụ: `vhlss2020_individual.csv`)*
> *2. Tên cột cho **Outcome (Y)**: [tên outcome từ Var Map] — tên cột trong file là gì?*
> *3. Tên cột cho **Treatment (X)**: [tên treatment từ Var Map] — tên cột trong file là gì?*
> *4. Tên cột cho **ID chính** (để ghép file): — tên cột là gì?*
> *5. Tên cột cho **Year/Time**: — tên cột là gì?*
>
> *Nếu bạn chưa tải data về, tôi vẫn có thể viết code với placeholder rõ ràng — nhưng bạn sẽ cần tự điền tên cột sau."*

**If user provides actual names:** Write code with real names. No placeholders.
**If user has not yet downloaded data:** Write code with clearly marked TODOs:

```r
# TODO: Replace "COLUMN_NAME_HERE" with actual column name from your CSV
# To find column names: run names(df_raw) after loading the file
outcome_col <- "COLUMN_NAME_HERE"  # Should be: [description from Var Map]
```

### Step 2 — Structure the R Script

A professional economics R script must follow this structure:

```
1. Header block (title, author, date, purpose, input, output)
2. Setup (rm(list=ls()), library calls, path definitions)
3. Data Import (read_csv with explicit col_types if needed)
4. Dataset-by-dataset cleaning (one section per source dataset)
5. Master merge (following Pipeline blueprint exactly)
6. Final standardization (winsorize, deflate, construct variables)
7. Quality checks (nrow, summary, anti_join check)
8. Export to data/clean/master_panel.csv
```

### Step 3 — Apply R Best Practices

- Use `|>` pipe operator (base R, available from R 4.1+)
- Use `dplyr` verbs: `mutate()`, `rename()`, `filter()`, `select()`, `left_join()`
- Use `case_when()` for complex recoding logic
- Use `DescTools::Winsorize()` for winsorizing
- **Never overwrite raw data.** All output goes to `data/clean/`.
- After every merge: run `anti_join()` to check unmatched rows
- Print row counts before and after key operations so user can verify

### Step 4 — Generate the R Script

**`code/01_data_cleaning.R`:**

```r
# ==============================================================================
# Script:  01_data_cleaning.R
# Project: [Topic from _index.md]
# Purpose: Clean and merge raw datasets → master_panel.csv
# Stage:   DATA (Skill 11)
# Input:   data/raw/[file1.csv], data/raw/[file2.csv]
# Output:  data/clean/master_panel.csv
# Author:  [To be filled]
# Date:    [YYYY-MM-DD]
# ==============================================================================

# 1. SETUP ---------------------------------------------------------------------
rm(list = ls())

library(tidyverse)
library(DescTools)   # for Winsorize()

# Set working directory to the research project root
# setwd("path/to/research/[topic-name]")  # Uncomment and adjust if needed

cat("Starting data cleaning pipeline...\n")

# 2. IMPORT DATA ---------------------------------------------------------------
cat("Loading raw data...\n")

df_micro <- read_csv(
  "data/raw/[actual_filename].csv",
  show_col_types = FALSE
)

df_macro <- read_csv(
  "data/raw/[actual_filename].csv",
  show_col_types = FALSE
)

cat("Loaded micro data:", nrow(df_micro), "rows\n")
cat("Loaded macro data:", nrow(df_macro), "rows\n")

# 3. CLEAN MICRO DATA ----------------------------------------------------------
cat("Cleaning micro dataset...\n")

df_micro_clean <- df_micro |>
  rename(
    year         = [actual_year_col],
    province_code = [actual_province_col],
    outcome_var  = [actual_outcome_col],
    treatment_var = [actual_treatment_col]
  ) |>
  # Drop rows where core variables are missing
  filter(
    !is.na(outcome_var),
    !is.na(treatment_var)
  ) |>
  # Construct derived variables
  mutate(
    # Example: binary indicator
    # informal_dummy = if_else(contract_type == 0, 1, 0),

    # Example: log transformation
    # log_wage = log(wage + 1)
  )

cat("Micro data after cleaning:", nrow(df_micro_clean), "rows\n")

# 4. CLEAN MACRO DATA ----------------------------------------------------------
cat("Cleaning macro dataset...\n")

df_macro_clean <- df_macro |>
  rename(
    year          = [actual_year_col],
    province_code = [actual_province_col]
    # Add more renames as needed
  )

cat("Macro data after cleaning:", nrow(df_macro_clean), "rows\n")

# 5. MASTER MERGE --------------------------------------------------------------
cat("Merging datasets...\n")

# Check for unmatched rows BEFORE merging
unmatched <- df_micro_clean |>
  anti_join(df_macro_clean, by = c("year", "province_code"))

if (nrow(unmatched) > 0) {
  cat("WARNING:", nrow(unmatched),
      "rows in micro data have no match in macro data.\n")
  cat("Check these year-province combinations.\n")
}

df_master <- df_micro_clean |>
  left_join(df_macro_clean, by = c("year", "province_code"))

cat("Master dataset:", nrow(df_master), "rows\n")

# 6. FINAL STANDARDIZATION -----------------------------------------------------
cat("Applying final cleaning rules...\n")

df_master <- df_master |>
  mutate(
    # Winsorize continuous unbounded variables
    # wage_w = Winsorize(wage, probs = c(0.01, 0.99), na.rm = TRUE),

    # Deflate monetary variables (adjust base year and CPI source as needed)
    # wage_real = wage_nominal / (cpi_index / cpi_base_year)
  )

# 7. QUALITY CHECK -------------------------------------------------------------
cat("\n--- Quality Check ---\n")
cat("Final dimensions:", nrow(df_master), "rows ×", ncol(df_master), "columns\n")
cat("Year range:", min(df_master$year), "–", max(df_master$year), "\n")
cat("Missing values in outcome:", sum(is.na(df_master$outcome_var)), "\n")
cat("Missing values in treatment:", sum(is.na(df_master$treatment_var)), "\n")
cat("---------------------\n")

# 8. EXPORT --------------------------------------------------------------------
write_csv(df_master, "data/clean/master_panel.csv")
cat("✅ master_panel.csv saved to data/clean/\n")
cat("Data cleaning pipeline complete.\n")
```

### Step 5 — Generate Explanation File

**`reports/data_4_code.md`** (English):
```markdown
# Data Code Explanation: [Topic]
Date: [YYYY-MM-DD]

## Overview
The cleaning script is at: `code/01_data_cleaning.R`
Output file: `data/clean/master_panel.csv`

## How to Run
1. Open RStudio.
2. Open the R Project file (or set working directory to `research/[topic]/`).
3. Ensure raw data files are in `data/raw/` with the exact filenames in the script.
4. Run the script top to bottom: Ctrl+Shift+Enter (Windows) or Cmd+Shift+Enter (Mac).
5. Check the console output for any WARNING messages.
6. Verify `master_panel.csv` appears in `data/clean/`.

## Key Operations
1. **Import:** Reads [N] raw CSV files.
2. **Cleaning:** [Brief summary of key transformations]
3. **Merge:** left_join on `year` and `province_code`.
4. **Standardization:** [Winsorize / deflate / construct variables]
5. **Quality check:** Prints row counts and missing value summary.

## If You See Warnings
- "N rows have no match": Check if province codes are consistent across files.
- "Column not found": Check column names with `names(df_raw)` after loading.

## TODO Items (if placeholders remain)
- [ ] Replace `[actual_outcome_col]` with real column name
- [ ] Replace `[actual_treatment_col]` with real column name
- [ ] Uncomment and adjust deflation code if monetary variables present
```

**`reports/data_4_code_v.md`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
- Change Skill 11 from ⬜ → ✅.
- Mark **DATA Stage: COMPLETE**.
- Key Decision: "Cleaning script written. [N] TODOs remaining / All actual names filled."

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

Present the script structure and highlight any sections that still have
placeholders:

```
💻 Script R đã được viết tại: code/01_data_cleaning.R

[Nếu có tên thật từ user]:
✅ Tất cả tên cột đã được điền từ thông tin bạn cung cấp.

[Nếu còn placeholder]:
⚠️ Còn [N] chỗ cần điền tên cột thật:
  - Dòng 35: outcome_col — bạn cần thay "COLUMN_NAME_HERE"
  - Dòng 36: treatment_col — bạn cần thay "COLUMN_NAME_HERE"

📋 Cách chạy:
  1. Mở RStudio, set working directory về thư mục dự án
  2. Chạy toàn bộ script (Ctrl+Shift+Enter)
  3. Kiểm tra console có WARNING không
  4. Xác nhận file master_panel.csv xuất hiện trong data/clean/

Bạn có muốn điều chỉnh gì không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 11 — Data Code. 🎉 Giai đoạn DATA hoàn thành!*
> *Bước tiếp theo: **Skill 12 — Estimand** — phát biểu chính xác phương trình hồi quy và định nghĩa estimand."*

---

## Self-check
- [ ] Actual column names collected from user before writing code?
- [ ] Any remaining TODOs clearly marked with comments?
- [ ] Script follows header → setup → import → clean → merge → export structure?
- [ ] `anti_join` check included after merge?
- [ ] Row count printed before and after key operations?
- [ ] Raw data files never overwritten?
- [ ] Output goes to `data/clean/` not `data/raw/`?
- [ ] Instructions for running include how to set working directory?
- [ ] Cả hai explanation files đã lưu vào `reports/`?

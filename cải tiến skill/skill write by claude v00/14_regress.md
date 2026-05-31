---
name: regress
skill_number: "14/20"
stage: EMPIRICS (3/4)
description: >
  Skill 14/20 — EMPIRICS Stage 3/4.
  Runs main regression models in a progressive specification ladder.
  Exports publication-ready tables using modelsummary. Guides user
  on reading economic magnitude, not just significance.
  Output: empirics_3_regress.qmd + _v.qmd + code/03_regression.R.
  Call ONLY after Skill 13 assumption test has PASSED.
dependencies:
  - reports/empirics_1_estimand.qmd
  - empirics_2_assume.qmd (assumption test must show PASS)
  - data/clean/master_panel.csv
next_skill: "15_robust"
---

# Skill 14 — Regress (Chạy hồi quy chính)

> **Skill 14/20** | Stage: EMPIRICS (3/4)
> ⏱ ~90 phút
> ⚠️ **Chỉ chạy bước này nếu Skill 13 đã PASS.**

---

## Nhiệm vụ duy nhất

**Chạy các mô hình hồi quy chính và xuất bảng kết quả chuẩn tạp chí** — xây dựng từ mô hình đơn giản nhất đến đầy đủ nhất để chứng minh tính ổn định của kết quả.

---

## Input bắt buộc

```
reports/empirics_1_estimand.qmd
reports/empirics_2_assume.qmd   ← Phải ghi rõ PASS
data/clean/master_panel.csv
```

Hỏi người dùng:
> *"Giả thuyết nhận dạng ở Skill 13 đã PASS chưa? Nếu chưa PASS, chúng ta không thể tiến hành bước này."*

Nếu user nói chưa pass → từ chối chạy và yêu cầu quay lại Skill 13.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Design the Specification Ladder

Build 4 progressively richer models (4 columns in the results table):

| Column | Label | Content |
|:-------|:------|:--------|
| (1) | Naive | Y ~ D only, no controls, no FE |
| (2) | Fixed Effects | Y ~ D with province + year FE |
| (3) | Core Controls | Y ~ D + essential controls + FE |
| (4) | Full Spec | Y ~ D + all controls + FE (preferred model) |

The progression from (1) to (4) tells a story about omitted variable bias.
If β shrinks significantly from (1) to (2): naive model had upward bias.
If β is stable from (2) to (4): result is not sensitive to control choices.

### Step 2 — Generate the R Script

**`code/03_regression.R`:**

```r
# ==============================================================================
# Script:  03_regression.R
# Project: [Topic]
# Purpose: Main regression analysis — specification ladder
# Stage:   EMPIRICS (Skill 14)
# Input:   data/clean/master_panel.csv
# Output:  output/tables/main_results.md
#          output/tables/main_results.docx
# ==============================================================================

rm(list = ls())
library(tidyverse)
library(fixest)
library(modelsummary)

df <- read_csv("data/clean/master_panel.csv", show_col_types = FALSE)

# --- SPECIFICATION LADDER -----------------------------------------------------

# Column 1: Naive (no controls, no FE)
m1 <- feols(
  outcome ~ treatment,
  data    = df,
  cluster = ~province
)

# Column 2: Add Fixed Effects
m2 <- feols(
  outcome ~ treatment | province + year,
  data    = df,
  cluster = ~province
)

# Column 3: Add Core Controls
m3 <- feols(
  outcome ~ treatment + control_1 + control_2 | province + year,
  data    = df,
  cluster = ~province
)

# Column 4: Full Specification (Preferred Model)
m4 <- feols(
  outcome ~ treatment + control_1 + control_2 + control_3 | province + year,
  data    = df,
  cluster = ~province
)

# --- EXPORT TABLE -------------------------------------------------------------

models <- list(
  "(1) Naive"         = m1,
  "(2) Province+Year FE" = m2,
  "(3) Core Controls" = m3,
  "(4) Full Spec"     = m4
)

# Coefficient labels for the table
coef_labels <- c(
  "treatment" = "Treatment Effect (β)"
  # Add more labels as needed
)

# Goodness-of-fit rows to show
gof_rows <- data.frame(
  "term"  = c("Province FE", "Year FE", "Core Controls", "All Controls"),
  "(1) Naive"            = c("No",  "No",  "No",  "No"),
  "(2) Province+Year FE" = c("Yes", "Yes", "No",  "No"),
  "(3) Core Controls"    = c("Yes", "Yes", "Yes", "No"),
  "(4) Full Spec"        = c("Yes", "Yes", "Yes", "Yes")
)

# Export to Markdown (for preview)
modelsummary(
  models,
  stars      = c("*" = 0.1, "**" = 0.05, "***" = 0.01),
  coef_map   = coef_labels,
  gof_omit   = "IC|Log|Adj|Within|RMSE",
  add_rows   = gof_rows,
  title      = "Main Regression Results",
  notes      = "Clustered standard errors at the province level in parentheses.",
  output     = "output/tables/main_results.md"
)

# Export to Word (for paper)
modelsummary(
  models,
  stars      = c("*" = 0.1, "**" = 0.05, "***" = 0.01),
  coef_map   = coef_labels,
  gof_omit   = "IC|Log|Adj|Within|RMSE",
  add_rows   = gof_rows,
  title      = "Main Regression Results",
  notes      = "Clustered standard errors at the province level in parentheses.",
  output     = "output/tables/main_results.docx"
)

cat("✅ Tables saved to output/tables/\n")
cat("Open output/tables/main_results.md to preview results.\n")
```

### Step 3 — Guide the Economic Interpretation

In the .qmd file, instruct the user exactly how to read the table:

1. **Direction:** Is β positive or negative? Does this match theory?
2. **Statistical significance:** Are stars stable from column (2) to (4)?
3. **Economic magnitude:** What does β mean in plain language?
   - Do NOT just state "β = -0.031, p < 0.01"
   - DO state: "A 10% increase in the minimum wage reduces the probability
     of informal employment by 0.31 percentage points, or approximately 6%
     relative to the baseline mean of 0.52."
4. **OVB direction:** Does β shrink, grow, or stay stable from (1) to (4)?

### Step 4 — Generate Output Files

**`reports/empirics_3_regress.qmd`** (English — standard YAML header):
````markdown
---
[Standard YAML header — lang: en]
title: "Main Regression Results: [Topic]"
---

## 1. Specification Ladder

The regression code is at `code/03_regression.R`.
Run it to generate `output/tables/main_results.md`.

**Table 2: Main Regression Results**

*(Insert rendered table output here after running the script)*

## 2. Reading the Results

### A. Coefficient Stability (Column 1 → Column 4)
[Does β change substantially? What does this imply about OVB?]

### B. Statistical Significance
[Are stars consistent across columns?]

### C. Economic Magnitude — MOST IMPORTANT
[Write the economic interpretation here after seeing actual results]

**Template:** "A [X]-unit increase in [treatment] leads to a [β × X]-unit
change in [outcome]. Relative to the sample mean of [outcome mean], this
represents a [percentage] change. This magnitude is [economically meaningful /
modest / large] because [context-specific comparison]."

## 3. Preferred Model: Column (4)

Coefficient of interest: β = [fill after running]
Standard error: [fill after running] (clustered at province level)
p-value: [fill after running]
N: [fill after running]
````

**`reports/empirics_3_regress_v.qmd`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md
Change Skill 14 from ⬜ → ✅.
Key Decision: "Main result: β = [value], [significance level]. Economic magnitude: [1 sentence]."
Fill in "Headline Result" field in Header.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📊 Script hồi quy chính đã được viết: code/03_regression.R

Specification ladder (4 columns):
  (1) Naive — chỉ có treatment, không có FE/controls
  (2) + Province FE + Year FE
  (3) + Core controls ([tên controls])
  (4) Full spec (Preferred model)

Output sẽ lưu tại:
  output/tables/main_results.md   (preview)
  output/tables/main_results.docx (cho bài báo)

Sau khi chạy, hãy paste kết quả Column (4) cho tôi để tôi
giúp bạn diễn giải economic magnitude.

Bạn có muốn điều chỉnh gì không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 14 — Regress. Hãy chạy script và paste kết quả Column (4) vào đây.*
> *Sau khi chúng ta xác nhận kết quả có ý nghĩa, bước tiếp theo là **Skill 15 — Robust** để 'đập phá' kết quả này."*

---

## Self-check
- [ ] Assumption test PASS confirmed before starting?
- [ ] 4-column specification ladder from naive to full spec?
- [ ] `modelsummary` exports both .md and .docx?
- [ ] FE indicators row added to table (Yes/No rows)?
- [ ] Economic magnitude interpretation template in .qmd?
- [ ] Headline Result field in `_index.md` filled after user reports results?
- [ ] Cả ba file đã được tạo?

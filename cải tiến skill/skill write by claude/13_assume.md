---
name: assume
skill_number: "13/20"
stage: EMPIRICS (2/4)
description: >
  Skill 13/20 — EMPIRICS Stage 2/4.
  Tests the critical identifying assumptions before running the main
  model. Generates R code for the appropriate test (event study for DiD,
  F-stat for IV, McCrary for RDD). If test FAILS, presents 3 specific
  remediation options before stopping.
  Output: empirics_2_assume.qmd + _v.qmd + code/02_assumptions.R.
  Call after Skill 12 (Estimand).
dependencies:
  - reports/empirics_1_estimand.qmd
  - data/clean/master_panel.csv
next_skill: "14_regress"
---

# Skill 13 — Assumptions (Kiểm tra giả thuyết nhận dạng)

> **Skill 13/20** | Stage: EMPIRICS (2/4)
> ⏱ ~90 phút
> ⚠️ **Nếu test FAIL, pipeline dừng cho đến khi vấn đề được giải quyết.**

---

## Nhiệm vụ duy nhất

**Kiểm tra tính hợp lệ của identification strategy** trước khi chạy bất kỳ mô hình chính nào. Sinh ra R code, hướng dẫn đọc kết quả, và nếu fail — đưa ra lộ trình giải quyết cụ thể.

---

## Input bắt buộc

```
reports/empirics_1_estimand.qmd
data/clean/master_panel.csv
```

Hỏi người dùng trước:
> *"Bạn đã chạy `01_data_cleaning.R` và có file `master_panel.csv` trong `data/clean/` chưa? Script này cần file đó để hoạt động."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Select the Appropriate Test

Based on the identification strategy from Skill 12:

| Strategy | Primary Test | R Package / Function |
|:---------|:-------------|:---------------------|
| DiD (Standard 2-period) | Parallel Trends — Event Study | `fixest::feols()` with `i(time_to_treat, ref = -1)` |
| DiD (Staggered adoption) | Group-Time Event Study | `did::att_gt()` + `did::aggte()` OR `fixest::sunab()` |
| IV | Weak Instrument — First-stage F-stat | `fixest::feols()` first stage summary |
| RDD | McCrary Density Test + Covariate Balance | `rddensity::rddensity()` |
| Matching | Covariate Balance (Standardized Mean Difference) | `cobalt::love.plot()` |

**CRITICAL for Staggered DiD:**
Do NOT use standard TWFE (two-way fixed effects) event study with staggered
treatment timing. This produces biased estimates due to heterogeneous
treatment effects. Use Sun-Abraham (2021) via `fixest::sunab()` or
Callaway-Sant'Anna (2021) via the `did` package.

### Step 2 — Write the R Test Script

Write `code/02_assumptions.R`. Key requirements:
- Load `master_panel.csv`
- Run the appropriate test
- Save all plots to `output/figures/` using `ggsave()` or `png()`
- Print numeric test results to console
- Reference period for event study: always `t = -1`

### Step 3 — Define Pass/Fail Criteria

State clearly what passing looks like for each test:

**DiD — Event Study Pass Criteria:**
- Pre-treatment coefficients (t ≤ -2) are statistically NOT different from zero
- Confidence intervals overlap zero in all pre-treatment periods
- No systematic pre-trend (upward or downward drift before treatment)
- Coefficients at t = -1 are normalized to zero by construction

**IV — First-Stage Pass Criteria:**
- F-statistic > 10 (Stock-Yogo rule of thumb)
- Preferably F > 104.7 (Montiel-Olea-Pflueger 5% critical value for robust inference)
- Coefficient on instrument is significant and in expected direction

**RDD — McCrary Pass Criteria:**
- Density test p-value > 0.05 (cannot reject continuity)
- Covariate balance: no pre-determined covariates discontinuous at cutoff

### Step 4 — 🔴 If Test FAILS — Present Remediation Options

**DO NOT allow the user to proceed to Skill 14 if the test fails.**

Instead, present THREE specific remediation options:

**For DiD parallel trends failure:**

> *"Pre-trend test cho thấy có sự khác biệt có hệ thống trước khi treatment xảy ra. Đây là vấn đề nghiêm trọng. Bạn có 3 lựa chọn:*
>
> *🔧 Lựa chọn 1 — Thêm unit-specific time trends:*
> *Cho phép mỗi tỉnh có xu hướng riêng theo thời gian.*
> *Code: `feols(Y ~ D | province + year + province[year], ...)`*
> *Phù hợp nếu: pre-trend có slope đồng đều giữa treated và control.*
>
> *🔧 Lựa chọn 2 — Thay đổi control group:*
> *Control group hiện tại có thể không phù hợp.*
> *Quay lại Skill 02 để xem xét lại — ví dụ: thay vì so sánh tất cả tỉnh, chỉ so sánh các tỉnh lân cận.*
>
> *🔴 Lựa chọn 3 — Pivot sang Synthetic Control:*
> *Nếu số lượng treated units nhỏ và pre-period dài.*
> *Gọi Skill 02 lại với flag 'consider_synthetic_control'.*
>
> *Bạn muốn thử lựa chọn nào?"*

### Step 5 — Generate Output Files

**`code/02_assumptions.R`:**

```r
# ==============================================================================
# Script:  02_assumptions.R
# Project: [Topic]
# Purpose: Test identifying assumptions
# Stage:   EMPIRICS (Skill 13)
# Input:   data/clean/master_panel.csv
# Output:  output/figures/assumption_test.png
# ==============================================================================

rm(list = ls())
library(tidyverse)
library(fixest)
# library(did)         # Uncomment if using Callaway-Sant'Anna
# library(rddensity)   # Uncomment if using RDD

df <- read_csv("data/clean/master_panel.csv", show_col_types = FALSE)

# --- EVENT STUDY (DiD) --------------------------------------------------------
# Step 1: Create relative time variable
# Replace 'treatment_year' with actual variable name
df <- df |>
  mutate(time_to_treat = year - treatment_year)

# Step 2: Run event study (reference period = -1)
event_study <- feols(
  outcome ~ i(time_to_treat, ref = -1) + control_1 |
    province + year,
  cluster = ~province,
  data = df |> filter(!is.na(time_to_treat))
)

# Step 3: Print results
summary(event_study)

# Step 4: Plot and save
png("output/figures/event_study.png", width = 900, height = 600, res = 120)
iplot(
  event_study,
  main   = "Event Study: Pre-trend Test",
  xlab   = "Years relative to treatment",
  ylab   = "Coefficient estimate",
  zero.par = list(col = "red", lty = 2)
)
dev.off()

cat("✅ Event study plot saved to output/figures/event_study.png\n")
cat("Review the plot: pre-treatment coefficients should cluster around zero.\n")
```

**`reports/empirics_2_assume.qmd`** (English — standard YAML header from AGENTS.md):
````markdown
---
[Standard YAML header — lang: en]
title: "Assumption Testing: [Topic]"
---

## 1. The Critical Assumption

For our [DiD/IV/RDD] strategy to be valid, we require:

**[State assumption in one sentence.]**

*Example (DiD):* "In the absence of the minimum wage change, informal
employment rates in treated and control provinces would have evolved
in parallel over time."

## 2. The Test

We test this using [Event Study / First-stage F-stat / McCrary density test].
Code: `code/02_assumptions.R`

## 3. Pass Criteria

| Criterion | Threshold | Result |
|:----------|:----------|:-------|
| [Pre-trend coefficients near zero] | p > 0.05 for t ≤ -2 | [Fill after running] |
| [F-statistic if IV] | F > 10 | [Fill after running] |

## 4. How to Read the Output

Run `code/02_assumptions.R` and open `output/figures/event_study.png`.

**If the assumption HOLDS (🟢 Pass):**
The pre-treatment period (left of the dashed vertical line at t = -1)
should show confidence intervals that cross the zero horizontal line.
No systematic upward or downward drift.

**If the assumption FAILS (🔴 Fail):**
You will see a clear trend before the policy happens.
DO NOT run the main regression. Return to this file and implement
one of the remediation options before proceeding.

## 5. Remediation Options (if FAIL)

**Option 1 — Unit-specific time trends:**
`feols(Y ~ D | province + year + province[year], cluster = ~province)`

**Option 2 — Restrict control group:**
[Specific suggestion based on this topic's context]

**Option 3 — Pivot to Synthetic Control:**
[Instructions for when this is appropriate]

## 6. Result

*(Fill after running the script)*
- Assumption test result: [🟢 Pass / 🔴 Fail]
- Notes: [Any caveats about sub-groups or specific periods]
````

**`reports/empirics_2_assume_v.qmd`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
Change Skill 13 from ⬜ → ✅.
If test fails and is unresolved: add 🔴 to Active Warnings.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
🧪 Script kiểm định giả thuyết đã được tạo: code/02_assumptions.R

Test cần chạy: [Event Study / F-stat / McCrary]
Output sẽ lưu tại: output/figures/[tên file].png

📋 Hướng dẫn chạy:
  1. Mở RStudio, đảm bảo working directory đúng
  2. Chạy code/02_assumptions.R
  3. Mở output/figures/[tên file].png

🟢 Nếu PASS: Báo cho tôi biết → tiếp tục Skill 14
🔴 Nếu FAIL: Báo kết quả → tôi sẽ hướng dẫn 3 hướng xử lý cụ thể

Bạn có muốn điều chỉnh gì trong script không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 13 — Assumptions. Hãy chạy script và báo kết quả.*
> *Nếu PASS → gọi **Skill 14 — Regress**. Nếu FAIL → báo cho tôi biết trước."*

---

## Self-check
- [ ] Test method matches identification strategy (staggered DiD ≠ standard TWFE)?
- [ ] Reference period for event study set to t = -1?
- [ ] Plot saved to `output/figures/` with explicit filename?
- [ ] Pass/fail criteria explicitly stated with numeric thresholds?
- [ ] If staggered DiD: Sun-Abraham or Callaway-Sant'Anna used (not TWFE)?
- [ ] 3 remediation options ready if test fails?
- [ ] Cả ba file (R script, .qmd EN, .qmd VI) đã được tạo?

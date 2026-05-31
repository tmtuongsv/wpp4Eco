---
name: robust
skill_number: "15/20"
stage: EMPIRICS (4/4)
description: >
  Skill 15/20 — EMPIRICS Stage 4/4.
  Designs and executes robustness checks including placebo tests,
  alternative samples, alternative measures, and varying FE structures.
  If main result is fragile, pipeline stops before writing stage.
  Output: empirics_4_robust.qmd + _v.qmd + code/04_robustness.R.
  Call after Skill 14 (Regress) with main results confirmed.
dependencies:
  - reports/empirics_3_regress.qmd (main result must be confirmed)
  - data/clean/master_panel.csv
next_skill: "16_intro"
---

# Skill 15 — Robust (Kiểm định tính vững)

> **Skill 15/20** | Stage: EMPIRICS (4/4)
> ⏱ ~90 phút

---

## Nhiệm vụ duy nhất

**"Đập phá" kết quả chính.** Thay đổi có hệ thống các giả định, đo lường, và nhóm mẫu để kiểm tra xem kết quả có thực sự vững hay chỉ là artifact của lựa chọn phân tích ban đầu.

---

## Input bắt buộc

```
reports/empirics_3_regress.qmd
data/clean/master_panel.csv
```

Hỏi người dùng:
> *"Kết quả hồi quy chính ở Skill 14 có tốt không? Hãy dán kết quả Column (4) vào đây để tôi thiết kế các bài test Robustness nhắm vào điểm yếu cụ thể của nó."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Identify the Achilles' Heel

Based on the main result and the identification strategy, identify 3–5
specific robustness checks that reviewers will inevitably request.

**Design robustness checks for specific weaknesses, not generically.**

A reviewer will ask: "What if your result is driven by [specific concern]?"
Each robustness check should directly address one such concern.

### Step 2 — Standard Robustness Check Menu

Select the most relevant from this menu based on the paper's context:

**1. Placebo Test (most important — mandatory)**
- Time placebo: Pretend treatment happened 3 years earlier. β should be zero.
- Space placebo: Assign treatment to a different group that should be unaffected.
- Expected result: β becomes statistically insignificant (p > 0.1).

**2. Alternative Sample**
- Drop the largest/most influential unit (e.g., drop Hanoi or HCMC)
- Drop a specific time period (e.g., remove COVID years 2020–2021)
- Restrict to a sub-sample where treatment is cleanest
- Expected result: β retains sign and significance.

**3. Alternative Outcome Measure**
- Use a different proxy for Y (e.g., log wage instead of wage level)
- Expected result: Same directional finding.

**4. Alternative Treatment Measure**
- Recode treatment differently (e.g., binary cutoff instead of continuous)
- Expected result: Same directional finding.

**5. Stricter Fixed Effects**
- Add region × year FE to control for regional-specific shocks
- Expected result: β remains significant with similar magnitude.

**6. Alternative Standard Errors**
- Cluster at a higher geographic level
- Use heteroskedasticity-robust SEs
- Expected result: Result survives.

### Step 3 — Pass/Fail Criteria

A result is ROBUST if across all checks:
- Sign of β does not flip
- β remains statistically significant at least at the 10% level
- Magnitude remains in the same economic ballpark

A result is FRAGILE (🔴 Red Flag) if:
- β becomes insignificant after dropping a single province or year
- β flips sign in more than one check
- Placebo test produces a significant result

**🔴 If FRAGILE: STOP.**
Do NOT proceed to the writing stage.
Alert the user and present options:
1. Investigate why the result is fragile (data quality issue?)
2. Lower the scope of the claim (narrow the population)
3. Lower the target journal tier accordingly

### Step 4 — Generate Output Files

**`code/04_robustness.R`:**

```r
# ==============================================================================
# Script:  04_robustness.R
# Project: [Topic]
# Purpose: Robustness and sensitivity checks
# Stage:   EMPIRICS (Skill 15)
# Input:   data/clean/master_panel.csv
# Output:  output/tables/robustness_results.md
#          output/tables/robustness_results.docx
# ==============================================================================

rm(list = ls())
library(tidyverse)
library(fixest)
library(modelsummary)

df <- read_csv("data/clean/master_panel.csv", show_col_types = FALSE)

# --- BASELINE (from Skill 14 for reference) -----------------------------------
m_base <- feols(
  outcome ~ treatment + control_1 + control_2 | province + year,
  data    = df,
  cluster = ~province
)

# --- ROBUSTNESS CHECK 1: Drop Largest Unit ------------------------------------
# Example: Drop capital city or outlier province
m_rob1 <- feols(
  outcome ~ treatment + control_1 + control_2 | province + year,
  data    = df |> filter(province_code != "01"),  # Adjust code as needed
  cluster = ~province
)

# --- ROBUSTNESS CHECK 2: Stricter Fixed Effects --------------------------------
m_rob2 <- feols(
  outcome ~ treatment + control_1 + control_2 | province + year + region^year,
  data    = df,
  cluster = ~province
)

# --- ROBUSTNESS CHECK 3: Alternative Outcome Measure --------------------------
# Example: Use log outcome instead of level
m_rob3 <- feols(
  log_outcome ~ treatment + control_1 + control_2 | province + year,
  data    = df,
  cluster = ~province
)

# --- PLACEBO TEST: Treatment 3 Years Earlier ----------------------------------
df_placebo <- df |>
  mutate(
    placebo_treatment = lag(treatment, n = 3)  # Adjust lag as needed
  )

m_placebo <- feols(
  outcome ~ placebo_treatment + control_1 + control_2 | province + year,
  data    = df_placebo,
  cluster = ~province
)

# --- EXPORT ROBUSTNESS TABLE --------------------------------------------------
models_rob <- list(
  "Baseline"         = m_base,
  "Drop Capital"     = m_rob1,
  "Stricter FE"      = m_rob2,
  "Alt. Outcome"     = m_rob3,
  "Placebo (t-3)"    = m_placebo
)

coef_labels <- c(
  "treatment"         = "Treatment Effect (β)",
  "placebo_treatment" = "Placebo Treatment (β)"
)

modelsummary(
  models_rob,
  stars    = c("*" = 0.1, "**" = 0.05, "***" = 0.01),
  coef_map = coef_labels,
  gof_omit = "IC|Log|Adj|Within|RMSE",
  title    = "Robustness Checks",
  notes    = "Clustered standard errors at province level. Placebo column should show insignificant coefficient.",
  output   = "output/tables/robustness_results.md"
)

modelsummary(
  models_rob,
  stars    = c("*" = 0.1, "**" = 0.05, "***" = 0.01),
  coef_map = coef_labels,
  gof_omit = "IC|Log|Adj|Within|RMSE",
  title    = "Robustness Checks",
  notes    = "Clustered standard errors at province level. Placebo column should show insignificant coefficient.",
  output   = "output/tables/robustness_results.docx"
)

cat("✅ Robustness table saved to output/tables/\n")
```

**`reports/empirics_4_robust.qmd`** (English — standard YAML header):
````markdown
---
[Standard YAML header — lang: en]
title: "Robustness Checks: [Topic]"
---

## 1. Robustness Strategy

To address potential concerns about our identification, we conduct [N] checks:

| Check | Column | Purpose |
|:------|:-------|:--------|
| Baseline | (1) | Reference — Full spec from Table 2 |
| Drop [unit] | (2) | Rule out results driven by [outlier] |
| Stricter FE | (3) | Control for region-specific time trends |
| Alt. outcome | (4) | Confirm finding is not proxy-specific |
| Placebo (t-3) | (5) | Falsification — should be insignificant |

## 2. Pass Criteria

- Checks (2)–(4): β retains sign and remains significant (p < 0.1)
- Check (5) Placebo: β is NOT significant (p > 0.1)

## 3. Table 3: Robustness Results

*(Insert rendered table here after running code/04_robustness.R)*

## 4. Assessment

*(Fill after running)*
- Overall verdict: [🟢 Robust / 🔴 Fragile]
- Notes on any checks that showed sensitivity: [...]
````

**`reports/empirics_4_robust_v.qmd`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md
- Change Skill 15 from ⬜ → ✅.
- Mark **EMPIRICS Stage: COMPLETE**.
- If fragile: add 🔴 to Active Warnings. Do not mark COMPLETE.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
🧪 Kế hoạch kiểm định tính vững:

Dựa vào kết quả chính β = [value], tôi thiết kế [N] bài test:

✅ Check 1 — Drop [unit]: loại trừ [lý do cụ thể]
✅ Check 2 — Stricter FE: kiểm soát [region×year trends]
✅ Check 3 — Alt. outcome: dùng [proxy thay thế]
🎯 Placebo — t-3: nếu β ở cột này có ý nghĩa thống kê,
   đó là dấu hiệu có vấn đề nghiêm trọng với identification.

Bạn có muốn thêm/bỏ check nào không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 15 — Robust. 🎉 Giai đoạn EMPIRICS hoàn thành!*
> *Hãy chạy script và báo kết quả. Nếu kết quả vững → **Skill 16 — Intro**.*
> *Nếu fragile → báo cho tôi biết để cùng xử lý trước khi viết bài."*

---

## Self-check
- [ ] Robustness checks designed for SPECIFIC weaknesses (not generic)?
- [ ] Placebo test included (mandatory)?
- [ ] Pass/fail criteria stated with numeric thresholds?
- [ ] If fragile: pipeline stop and remediation options provided?
- [ ] Both .md and .docx table outputs configured?
- [ ] Cả ba file đã được tạo?

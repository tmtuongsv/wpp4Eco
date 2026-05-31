---
name: estimand
skill_number: "12/20"
stage: EMPIRICS (1/4)
description: >
  Skill 12/20 — EMPIRICS Stage 1/4.
  Translates the causal research question into a formal econometric
  equation. Defines the exact estimand (ATT/LATE/ATE), baseline
  specification, fixed effects, and clustered standard errors.
  Output: empirics_1_estimand.qmd + _v.qmd.
  Call after Skill 11 (Data Code) with master_panel.csv confirmed present.
dependencies:
  - reports/position_3_pitch.md
  - reports/data_1_varmap.md
  - data/clean/master_panel.csv (must exist)
next_skill: "13_assume"
---

# Skill 12 — Estimand (Phương trình hồi quy)

> **Skill 12/20** | Stage: EMPIRICS (1/4)
> ⏱ ~45 phút

---

## Nhiệm vụ duy nhất

**Toán học hóa ý tưởng.** Dịch câu hỏi nhân quả thành phương trình hồi quy chính thức — định nghĩa chính xác hệ số cần ước lượng, fixed effects, và mức cluster của standard errors.

---

## Input bắt buộc

```
reports/position_3_pitch.md
reports/data_1_varmap.md
data/clean/master_panel.csv   ← Phải tồn tại trước khi tiếp tục
```

Nếu `master_panel.csv` chưa có → nhắc người dùng chạy `code/01_data_cleaning.R` trước.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define the Estimand

What exact causal parameter are we estimating?

| Estimand | When to use |
|:---------|:------------|
| **ATT** (Average Treatment on the Treated) | DiD — average effect for units that received treatment |
| **LATE** (Local Average Treatment Effect) | IV — effect for compliers only |
| **ATE** (Average Treatment Effect) | RCT — rare in quasi-experiments |

State in plain language what this estimand means for THIS study.

### Step 2 — Construct the Baseline Equation

Write the exact econometric equation using LaTeX.

Rules:
- Use correct subscripts: `i` = individual, `t` = time, `p` = province/region, `f` = firm
- Label the treatment variable as D (or X if continuous treatment)
- Label the outcome as Y
- The coefficient of interest should be β (beta)
- List ALL components: treatment, controls, fixed effects, error term

### Step 3 — Specify Fixed Effects

What unobserved heterogeneity must be absorbed?

| Fixed Effect | What it controls | Example |
|:-------------|:-----------------|:--------|
| Unit FE (δᵢ or δₚ) | Time-invariant unit characteristics | Province geography, culture |
| Time FE (τₜ) | Aggregate shocks common to all units | Macroeconomic cycles |
| Unit × Time FE | Unit-specific time trends | Province-specific growth trends |

In R, use `fixest::feols()`. Specify multiple FEs with `|` separator.

### Step 4 — Specify Standard Errors

**Critical rule:** Cluster standard errors at the level of treatment assignment.

If treatment varies at the province level → cluster at province.
If treatment varies at the firm level → cluster at firm.
Clustering at a lower level (e.g., individual when treatment is provincial)
will severely understate standard errors → over-rejection of null.

### Step 5 — Generate Output Files

Use the standard `.qmd` template from `AGENTS.md`.

**`reports/empirics_1_estimand.qmd`** (English):
````markdown
---
[Standard AGENTS.md YAML header — lang: en]
title: "Estimand & Specification: [Topic]"
---

## 1. Target Estimand

We estimate the **[ATT / LATE / ATE]**.

**Definition in plain language:** [e.g., "The average effect of the minimum
wage increase on the probability of informal employment, for provinces that
experienced a larger-than-median wage increase."]

## 2. Baseline Econometric Specification

$$Y_{ipt} = \alpha + \beta D_{pt} + \gamma' X_{ipt} + \delta_p + \tau_t + \varepsilon_{ipt}$$

**Notation:**

| Symbol | Meaning |
|:-------|:--------|
| $Y_{ipt}$ | [Outcome: e.g., informal employment status of worker i in province p at time t] |
| $D_{pt}$ | [Treatment: e.g., log regional minimum wage in province p at time t] |
| $\beta$ | **Coefficient of interest** — our causal estimand |
| $X_{ipt}$ | Vector of time-varying controls: [list controls] |
| $\delta_p$ | Province fixed effects (absorb time-invariant provincial characteristics) |
| $\tau_t$ | Year fixed effects (absorb aggregate macroeconomic shocks) |
| $\varepsilon_{ipt}$ | Error term |

## 3. Standard Errors

- **Clustering level:** [Province / Firm / District]
- **Reasoning:** Treatment ([treatment name]) is assigned at the [level] level.
  Clustering at a lower level would understate standard errors and lead to
  over-rejection of the null hypothesis (Moulton, 1990).

## 4. R Implementation

```r
library(fixest)

model <- feols(
  outcome ~ treatment + control_1 + control_2 | province + year,
  data = df,
  cluster = ~province
)

summary(model)
```

## 5. Interpretation of β

A one-unit increase in [treatment variable] is associated with a [β]-unit
change in [outcome variable], holding province and year fixed effects constant.

**Economic magnitude:** [Translate β into plain economic terms, e.g.,
"a 10% increase in the minimum wage corresponds to a [10β] percentage point
change in the probability of informal employment."]
````

**`reports/empirics_1_estimand_v.qmd`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
Change Skill 12 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📐 Phương trình hồi quy chính:

Yᵢₚₜ = α + β Dₚₜ + γ'Xᵢₚₜ + δₚ + τₜ + εᵢₚₜ

Estimand: [ATT / LATE / ATE]
β đo lường: [1 câu giải thích bằng tiếng Việt plain language]

Fixed Effects: Province FE + Year FE
Standard Errors: Clustered tại level [province/firm/...]
Lý do cluster: [1 câu giải thích]

Triển khai R: feols(Y ~ D + X | province + year, cluster = ~province)

Bạn có muốn điều chỉnh phương trình hoặc specification không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 12 — Estimand. Bước tiếp theo: **Skill 13 — Assumptions** — kiểm tra giả thuyết nhận dạng trước khi chạy mô hình chính."*

---

## Self-check
- [ ] Subscripts (i, p, t, f) consistent with data structure?
- [ ] β explicitly labeled as "coefficient of interest"?
- [ ] Clustering level matches level of treatment assignment?
- [ ] Economic magnitude interpretation included (not just β notation)?
- [ ] R code uses `fixest::feols()` with correct cluster syntax?
- [ ] Cả hai .qmd files đã lưu vào `reports/`?

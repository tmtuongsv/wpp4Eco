---
name: estimand
description: >
  Skill 10/17 — EMPIRICS Stage 1/4.
  Translates the causal research question into a formal econometric equation.
  Defines the exact Estimand (e.g., ATT, LATE) and specifies the baseline
  regression specification, including fixed effects and clustered standard
  errors. Output: empirics_1_estimand.qmd. Call after completing skill 09_code.
---

# 10_estimand — Estimand (Phương trình hồi quy)

> **Skill 10/17** | Stage: EMPIRICS (1/4)
> ⏱ ~45 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Toán học hóa ý tưởng.** Dịch câu hỏi nhân quả và sơ đồ biến số thành một **phương trình hồi quy thực nghiệm** rõ ràng, định nghĩa chính xác hệ số nào là hệ số nhân quả cần tìm (Estimand), các cố định (Fixed Effects) và sai số chuẩn (Standard Errors).

---

## Input bắt buộc

Đọc 2 file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/position_3_pitch.md
research/<tên-chủ-đề>/reports/data_1_varmap.md
```

Nếu thiếu file → nhắc người dùng hoàn thành các bước trước.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define the Estimand

What is the exact causal parameter we are trying to estimate?
- **ATE (Average Treatment Effect):** Rare in quasi-experiments.
- **ATT (Average Treatment on the Treated):** Common in DiD.
- **LATE (Local Average Treatment Effect):** Common in IV and RDD.

Identify the target parameter based on the identification strategy chosen in the Pitch.

### Step 2 — Construct the Baseline Equation

Write the exact econometric equation using LaTeX math formatting.
- Ensure indices (subscripts) are correct. (e.g., $i$ for individual, $t$ for time, $p$ for province).
- Specify the Treatment variable $D_{it}$ and the Outcome $Y_{it}$.
- Define the main coefficient of interest (usually $\beta$ or $\delta$).

### Step 3 — Specify Fixed Effects and Standard Errors

**Fixed Effects (FE):**
- What unobserved heterogeneity must be absorbed?
- *Rule of thumb:* Panel data usually requires Unit FE (e.g., individual or firm) and Time FE (e.g., year).
- In R, we will use the `fixest` package (`feols`), so think in terms of multiple fixed effects.

**Standard Errors (SE):**
- Where does the treatment variation occur? Errors must be clustered at the level of treatment assignment to account for within-group correlation (Moulton factor).
- E.g., if Minimum Wage is set at the province level, cluster SEs at the province level, NOT the individual level.

### Step 4 — Generate Output Files

Create a Quarto Markdown file (.qmd) so it can render math and code properly later.

**`empirics_1_estimand.qmd`** (English):
```markdown
---
title: "Estimand & Specification: [Topic]"
date: today
format: html
---

## 1. The Target Estimand
We aim to estimate the **[ATT / LATE / ATE]**.
- **Definition:** [e.g., The average effect of the minimum wage increase specifically on those provinces that experienced the increase.]

## 2. Baseline Econometric Specification
The primary estimating equation is:

$$ Y_{ipt} = \alpha + \beta D_{pt} + \gamma X_{ipt} + \delta_p + \tau_t + \varepsilon_{ipt} $$

Where:
- $Y_{ipt}$: [Outcome variable, e.g., Informality status of worker i in province p at time t]
- $D_{pt}$: [Treatment variable, e.g., Minimum wage exposure]
- $\beta$: **The coefficient of interest** (our causal estimand)
- $X_{ipt}$: Vector of time-varying individual/regional controls
- $\delta_p$: Province fixed effects (absorbs time-invariant regional characteristics)
- $\tau_t$: Year fixed effects (absorbs macroeconomic shocks common to all)
- $\varepsilon_{ipt}$: Error term

## 3. Standard Errors
- **Clustering level:** [e.g., Province]
- **Reasoning:** Treatment (minimum wage policy) varies at the province level. Failing to cluster at this level will severely understate the standard errors and lead to over-rejection of the null hypothesis.

## 4. Implementation Note for R
We will estimate this using the `feols()` function from the `fixest` package in R:
`feols(Y ~ D + X | province + year, data = df, cluster = ~province)`
```

**`empirics_1_estimand_v.qmd`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 10 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 11)

- [ ] Phương trình hồi quy có chứa các chỉ số (subscripts $i, t$) khớp với cấu trúc data không?
- [ ] Mức độ cluster của sai số chuẩn (Standard Errors) đã được xác định đúng tại "level of treatment assignment" chưa?
- [ ] Ký hiệu $\beta$ (hệ số quan tâm) đã được chỉ ra rõ ràng chưa?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & informality

```
Estimand: ATT (Average Treatment on the Treated).
Equation: $Informal_{ipt} = \alpha + \beta Log(MW_{pt}) + \gamma X_{ipt} + \mu_p + \theta_t + \varepsilon_{ipt}$
Coefficient of interest: $\beta$ measures the percentage point change in the probability of being informal for a 1% increase in the regional minimum wage.
Standard Errors: Clustered at the Province ($p$) level, because MW is assigned at the regional level.
```

---

## Chuyển tiếp

> ✅ Xong skill 10 — Estimand.
> **Bước tiếp theo:** Gọi skill **11_assume**
> *"Phương trình đã có. Nhưng trước khi bấm nút chạy mô hình, chúng ta phải kiểm tra xem các 'giả thuyết nhận dạng' (như Parallel Trends) có bị vi phạm không."*

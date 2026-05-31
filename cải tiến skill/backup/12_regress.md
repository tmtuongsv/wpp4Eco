---
name: regress
description: >
  Skill 12/17 — EMPIRICS Stage 3/4.
  Executes the main regression models. Progressively builds specifications
  from baseline to full controls with fixed effects. Generates publication-ready
  tables using modelsummary. Output: empirics_3_regress.qmd and 
  03_regression.R. Call after completing skill 11_assume (if passed).
---

# 12_regress — Regress (Chạy hồi quy chính)

> **Skill 12/17** | Stage: EMPIRICS (3/4)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Chạy các mô hình hồi quy chính và xuất bảng kết quả chuẩn tạp chí.** Thiết kế code R sao cho kết quả đi từ mô hình đơn giản nhất (baseline) đến mô hình đầy đủ (full spec) để chứng minh tính vững chắc ban đầu.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/empirics_1_estimand.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Giả thuyết nhận dạng ở bước 11 đã pass chưa? Nếu đã pass, chúng ta sẽ bắt đầu chạy mô hình chính nhé."*

*(Nếu user nói chưa pass, AI phải từ chối chạy bước 12 và yêu cầu quay lại sửa mô hình).*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Design the Specification Ladder

A good economics paper never presents just one regression. It builds the case progressively (usually 3-5 columns in a table):
- **Column 1:** Naive / Baseline (Y ~ D)
- **Column 2:** Add Fixed Effects (Y ~ D | FE)
- **Column 3:** Add Core Controls (Y ~ D + X_core | FE)
- **Column 4:** Add Secondary Controls / Interactions (Full Spec)

### Step 2 — Generate the R Script

Write `code/03_regression.R` using the modern R econometrics stack:
- Use `fixest::feols()` for fast fixed effects and automatic clustering.
- Use `modelsummary::modelsummary()` to export publication-ready tables.
- Save tables directly to `output/tables/`.

**`code/03_regression.R`**:
```R
# ==============================================================================
# Script: 03_regression.R
# Purpose: Main regression analysis
# Stage: EMPIRICS (Skill 12)
# ==============================================================================

library(tidyverse)
library(fixest)
library(modelsummary)

# 1. Load Data
df <- read_csv("data/clean/master_panel.csv")

# 2. Run Specifications
# Spec 1: No controls, no FE (Naive)
m1 <- feols(outcome ~ treatment, data = df, cluster = ~province)

# Spec 2: Add Fixed Effects
m2 <- feols(outcome ~ treatment | province + year, data = df, cluster = ~province)

# Spec 3: Add Core Controls
m3 <- feols(outcome ~ treatment + control_1 + control_2 | province + year, 
            data = df, cluster = ~province)

# Spec 4: Full Specification (Preferred model)
m4 <- feols(outcome ~ treatment + control_1 + control_2 + control_3 | 
            province + year, data = df, cluster = ~province)

# 3. Export Publication-Ready Table
models <- list(
  "Naive" = m1,
  "Base FE" = m2,
  "Core Controls" = m3,
  "Full Spec" = m4
)

# Customize how the table looks
# Set output to markdown for quick viewing, and tex/docx for the paper
modelsummary(models, 
             stars = c('*' = .1, '**' = .05, '***' = .01),
             coef_map = c("treatment" = "Treatment Effect (\u03B2)"),
             gof_omit = "IC|Log|Adj|Within",
             title = "Main Regression Results",
             output = "output/tables/main_results.md")

modelsummary(models, 
             stars = c('*' = .1, '**' = .05, '***' = .01),
             coef_map = c("treatment" = "Treatment Effect (\u03B2)"),
             gof_omit = "IC|Log|Adj|Within",
             output = "output/tables/main_results.docx")

print("Regressions complete. Tables saved to output/tables/")
```

### Step 3 — Guide the Economic Interpretation

In the `.qmd` file, instruct the user exactly *how* to read the table once it's generated. Economists care about:
1. **Direction:** Positive or negative?
2. **Statistical Significance:** Are the stars stable across columns?
3. **Economic Magnitude:** Does the coefficient size actually matter in the real world? (e.g., "A 10% increase causes a 0.01% drop... technically significant, but economically meaningless.")
4. **Omitted Variable Bias (OVB) Direction:** How does the coefficient change from Col 1 to Col 4? If it shrinks, the naive model had upward bias.

### Step 4 — Generate Output Files

**`empirics_3_regress.qmd`** (English):
```markdown
---
title: "Main Regression Results: [Topic]"
date: today
format: html
---

## 1. Execution
The regression code has been generated in `code/03_regression.R`.
Please run this script in RStudio.

## 2. Reading the Output
Once the script runs, open `output/tables/main_results.md`. Look specifically at Column 4 (the Full Spec):

**A. Coefficient Stability**
Does the coefficient $\beta$ survive the inclusion of fixed effects and controls (from Col 1 to Col 4)? If it completely disappears or flips sign unexpectedly, our identification might be fragile.

**B. Economic Magnitude (Crucial)**
Write down the interpretation of the coefficient here:
- *[Example: The coefficient is -0.05. This means a 1 unit increase in X leads to a 5 percentage point decrease in Y. Relative to the baseline mean of Y (which is 0.50), this is a 10% effect. This is an economically meaningful impact.]*

## 3. Next Steps
If the main result is statistically significant and economically meaningful, we must now attack it from every angle to prove it isn't a statistical fluke. That is the job of Skill 13 (Robustness Checks).
```

**`empirics_3_regress_v.qmd`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 12 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 13)

- [ ] Code R có sử dụng `fixest::feols` và cấu hình `cluster` đúng chưa?
- [ ] Bảng kết quả có xây dựng theo từng nấc (từ naive đến full spec) không?
- [ ] Hướng dẫn đọc kết quả có nhắc đến "Economic Magnitude" không (đây là nguyên tắc thiết kế số 4 trong Hiến pháp)?
- [ ] Cả ba file (`.R`, `.qmd` EN, `.qmd` VI) đã được tạo chưa?

---

## Chuyển tiếp

> ✅ Xong skill 12 — Regress.
> **Bước tiếp theo:**
> *"Hãy chạy code và đưa tôi xem kết quả (bạn có thể copy kết quả của Column 4). Nếu chúng ta có kết quả đẹp, bước tiếp theo sẽ là gọi skill **13_robust** để 'đập phá' kết quả này xem nó có vững không."*

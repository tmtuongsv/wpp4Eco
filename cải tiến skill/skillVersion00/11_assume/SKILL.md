---
name: assume
description: >
  Skill 11/17 — EMPIRICS Stage 2/4.
  Tests the critical identifying assumptions of the chosen strategy
  before running the main model. Generates R code to test Parallel
  Trends (Event Study for DiD), F-stat for weak instruments (IV), or
  McCrary sorting test (RDD). Output: empirics_2_assume.qmd and 
  02_assumptions.R. Call after completing skill 10_estimand.
---

# 11_assume — Assumptions (Kiểm tra giả thuyết nhận dạng)

> **Skill 11/17** | Stage: EMPIRICS (2/4)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Kiểm tra tính hợp lệ của Identification Strategy.** Sinh ra đoạn code R để người dùng chạy và tự tay vẽ ra các biểu đồ/chỉ số kiểm định (như Event Study plot, F-statistic). Nếu test thất bại (cờ đỏ), cảnh báo người dùng.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/empirics_1_estimand.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Chúng ta chuẩn bị kiểm tra giả thuyết nhận dạng. Bạn đã chạy xong file `01_data_cleaning.R` và có file `master_panel.csv` chưa?"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Identify the Required Test

Based on the Estimand and Identification Strategy, determine the standard econometric test:

| Strategy | Primary Test | R Package / Function |
|:---------|:-------------|:---------------------|
| **DiD** (Standard) | Parallel Trends (Event Study) | `fixest::feols(..., i(time_to_treat))` |
| **DiD** (Staggered) | Group-Time Event Study | `did::att_gt()` or `fixest::sunab()` |
| **IV** | Weak Instrument Test (First-stage F-stat) | `fixest::feols()` summary output |
| **RDD** | McCrary Sorting Test (Density) & Covariate Balance | `rddensity::rddensity()` |
| **Matching** | Covariate Balance (Standardized Bias) | `cobalt::love.plot()` |

### Step 2 — Generate the R Script

Write an R script (`code/02_assumptions.R`) that loads the master data and runs the specific test. The code must produce a visualization (plot) if applicable, as reviewers demand visual proof of assumptions.

**Crucial R Code Guidelines:**
- For Event Studies, always set the period immediately before treatment ($t = -1$) as the reference category.
- Plot event studies using `fixest::iplot()`.
- Export the plot to `output/figures/` using `ggsave()`.

### Step 3 — Generate Output Files

**`code/02_assumptions.R`**:
```R
# ==============================================================================
# Script: 02_assumptions.R
# Purpose: Test identifying assumptions (e.g., Parallel Trends)
# Stage: EMPIRICS (Skill 11)
# ==============================================================================

library(tidyverse)
library(fixest)

# 1. Load Data
df <- read_csv("data/clean/master_panel.csv")

# 2. Run Assumption Test (Example: Event Study for DiD)
# Create relative time variable (time_to_treat = year - treatment_year)
# Reference period is -1 (the year right before treatment)

event_study <- feols(outcome ~ i(time_to_treat, ref = -1) + X | 
                     province + year, 
                     cluster = ~province, 
                     data = df)

# 3. Plot and Save
png("output/figures/event_study.png", width = 800, height = 600)
iplot(event_study, main = "Event Study: Pre-trend Testing")
dev.off()

print("Test complete. Check output/figures/event_study.png for parallel trends.")
```

**`empirics_2_assume.qmd`** (English):
```markdown
---
title: "Assumption Testing: [Topic]"
date: today
format: html
---

## 1. The Critical Assumption
For our [DiD/IV/RDD] strategy to be valid, we must assume that:
[State the assumption, e.g., "In the absence of the minimum wage increase, informal employment in treated and control provinces would have evolved in parallel."]

## 2. The Test
We test this by running an Event Study (code generated in `code/02_assumptions.R`).
- **If the assumption holds:** The pre-treatment coefficients ($t \le -2$) should be statistically indistinguishable from zero (the confidence intervals should cross the zero line).
- **If the assumption fails:** We will see a clear upward or downward trend *before* the policy happens, indicating selection bias or anticipation effects.

## 3. Instructions for User
1. Run `code/02_assumptions.R`.
2. Open `output/figures/event_study.png` (or look at the F-stat in the console).
3. **Analyze the result:** Does it pass the visual test?
   - 🟢 Pass: Proceed to the main regression (Skill 12).
   - 🔴 Fail: **STOP.** Do not run the main regression. We must either change the control group, add specific time trends, or abandon the strategy.
```

**`empirics_2_assume_v.qmd`** (Vietnamese) — same structure, fully translated.

---

### Step 4 — Update `_index.md`

Change skill 11 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 12)

- [ ] Lệnh kiểm định có chính xác với phương pháp không? (Ví dụ: Staggered DiD mà dùng Event Study chuẩn là sai, phải dùng Sun-Abraham hoặc Callaway-Sant'Anna).
- [ ] Code R có lưu biểu đồ vào đúng thư mục `output/figures/` không?
- [ ] Lời cảnh báo cờ đỏ (🔴 Fail) có đủ mạnh không? (Tuyệt đối không nhắm mắt chạy tiếp nếu pre-trend bị gãy).
- [ ] Cả ba file (`.R`, `.qmd` EN, `.qmd` VI) đã được tạo/cập nhật chưa?

---

## Chuyển tiếp

> ✅ Xong skill 11 — Assumptions.
> **Bước tiếp theo:**
> *"Hãy mở R lên chạy file `02_assumptions.R` và nhìn vào kết quả biểu đồ. Báo cho tôi biết pre-trend có phẳng (đi ngang số 0) hay không? Nếu ổn, chúng ta sẽ gọi skill **12_regress** để xem tác động thật sự."*

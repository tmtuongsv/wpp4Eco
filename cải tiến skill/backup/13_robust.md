---
name: robust
description: >
  Skill 13/17 — EMPIRICS Stage 4/4.
  Designs and executes robustness checks (e.g., placebo tests, dropping
  specific years/regions, alternative functional forms, adding/removing controls)
  to ensure the main finding is not driven by arbitrary analytical choices.
  Output: empirics_4_robust.qmd and 04_robustness.R.
  Call after completing skill 12_regress.
---

# 13_robust — Robust (Kiểm định tính vững)

> **Skill 13/17** | Stage: EMPIRICS (4/4)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**"Đập phá" kết quả chính.** Cố tình thử thay đổi các giả định, cách đo lường, và nhóm mẫu để xem kết quả tìm được ở bước 12 có bị "biến mất" không. Nếu kết quả sống sót qua mọi bài test, nó là kết quả "vững" (robust).

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/empirics_3_regress.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Kết quả hồi quy chính ở bước 12 có tốt không (hệ số có ý nghĩa và dấu như kỳ vọng không)? Hãy dán kết quả đó vào đây để tôi thiết kế các bài test Robustness nhắm thẳng vào điểm yếu của nó nhé."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Identify the Achilles' Heel

Every empirical paper has a weak spot. Based on the main regression, identify 3-4 specific robustness checks that reviewers will inevitably ask for.

**Common Robustness Checks:**
1. **Placebo Test (In Time or Space):** Pretend the policy happened 3 years earlier, or in a different control group. The effect should be ZERO.
2. **Alternative Sample:** Drop the largest region (e.g., Drop Hanoi/HCMC) or specific years (e.g., Drop COVID years 2020-2021) to ensure results aren't driven by outliers.
3. **Alternative Measurement:** Use a different proxy for the outcome or treatment (e.g., Log Wage instead of Wage Level).
4. **Varying Fixed Effects:** Try stricter FEs (e.g., Region-by-Year FE instead of separate Region and Year FEs).
5. **Alternative Standard Errors:** Try clustering at a higher level (e.g., State instead of County).

### Step 2 — Generate the R Script

Write `code/04_robustness.R` to run these checks and output a single summary table comparing the main coefficient across all robustness models.

**`code/04_robustness.R`**:
```R
# ==============================================================================
# Script: 04_robustness.R
# Purpose: Robustness and Sensitivity Checks
# Stage: EMPIRICS (Skill 13)
# ==============================================================================

library(tidyverse)
library(fixest)
library(modelsummary)

# 1. Load Data
df <- read_csv("data/clean/master_panel.csv")

# Baseline Model (from Skill 12)
m_base <- feols(outcome ~ treatment + control_1 | province + year, 
                data = df, cluster = ~province)

# 2. Robustness Checks
# Check 1: Drop Outlier Regions (e.g., capital city)
m_rob1 <- feols(outcome ~ treatment + control_1 | province + year, 
                data = df %>% filter(province_code != "01"), cluster = ~province)

# Check 2: Stricter Fixed Effects (e.g., Region-Year specific trends)
m_rob2 <- feols(outcome ~ treatment + control_1 | province + year + macro_region^year, 
                data = df, cluster = ~province)

# Check 3: Placebo Treatment (e.g., pretend treatment happened to a placebo variable)
# m_rob3 <- feols(placebo_outcome ~ treatment + control_1 | province + year, ...)

# 3. Export Comparison Table
models_rob <- list(
  "Baseline" = m_base,
  "Drop Capital" = m_rob1,
  "Strict FE" = m_rob2
)

modelsummary(models_rob, 
             stars = c('*' = .1, '**' = .05, '***' = .01),
             coef_map = c("treatment" = "Treatment Effect (\u03B2)"),
             gof_omit = "IC|Log|Adj|Within",
             title = "Robustness Checks",
             output = "output/tables/robustness_results.md")

print("Robustness checks complete. Table saved to output/tables/")
```

### Step 3 — Guide the Interpretation

Explain to the user what "passing" these tests looks like:
- The coefficient $\beta$ doesn't have to be exactly the same number.
- It MUST retain the same sign (positive/negative).
- It MUST remain statistically significant (at least at the 10% level).
- For Placebo tests, the coefficient MUST BE zero (not significant).

### Step 4 — Generate Output Files

**`empirics_4_robust.qmd`** (English):
```markdown
---
title: "Robustness Checks: [Topic]"
date: today
format: html
---

## 1. Designed Robustness Tests
To convince skeptics, we will run the following stress tests (Code in `code/04_robustness.R`):
1. **[Test 1 Name]:** [Why we do it]
2. **[Test 2 Name]:** [Why we do it]
3. **[Placebo Test]:** [Why we do it]

## 2. Evaluation Criteria
After running the script, open `output/tables/robustness_results.md`.
- **Pass condition for Checks 1 & 2:** The coefficient remains significant and the sign does not flip.
- **Pass condition for Placebo:** The coefficient becomes insignificant (near zero).

## 3. Verdict
*(User to fill after running code)*
- Did the results survive the stress tests? 
- Are there any caveats we need to admit in the final paper?
```

**`empirics_4_robust_v.qmd`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 13 from ⬜ → ✅.
Mark **EMPIRICS Stage: ✅ COMPLETE**.

---

## Self-check (Trước khi sang skill 14)

- [ ] Có ít nhất 3 bài test robustness cụ thể chưa?
- [ ] Có thiết kế Placebo test (test giả dược) không? (Rất quan trọng để chứng minh causal inference).
- [ ] Code R có xuất ra một bảng so sánh ngang (`modelsummary`) để dễ nhìn không?
- [ ] Cả ba file (`.R`, `.qmd` EN, `.qmd` VI) đã được tạo chưa?

---

## 🔴 Cờ đỏ (Red Flag)
Nếu kết quả chính biến mất (trở thành insignificant hoặc đổi dấu) chỉ vì bạn loại bỏ 1 năm hoặc 1 tỉnh ra khỏi data, kết quả của bạn là "Fragile" (Mong manh), KHÔNG "Robust". AI phải khuyên người dùng xem lại dữ liệu hoặc hạ thấp tham vọng (target journal).

---

## Chuyển tiếp

> ✅ Xong skill 13 — Robust.
> 🎉 **Giai đoạn EMPIRICS hoàn thành! Căn nhà đã xây xong phần thô.**
> **Bước tiếp theo:** Gọi skill **14_intro**
> *"Nghiên cứu của chúng ta đã có kết quả vững chắc. Bây giờ chuyển sang giai đoạn WRITER — và chúng ta sẽ bắt đầu bằng phần khó nhất: viết Introduction (Mở bài)."*

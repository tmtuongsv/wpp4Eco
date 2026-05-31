---
name: data-code
description: >
  Skill 09/17 — DATA Stage 4/4.
  Writes the actual R script to execute the data pipeline designed in
  skill 08. Emphasizes reproducibility, using tidyverse/dplyr, and saving
  the final output as a .csv file. Output: 01_data_cleaning.R and
  data_4_code_explanation.md. Call after completing skill 08_pipeline.
---

# 09_code — Data Code (Viết Script Xử lý Dữ liệu)

> **Skill 09/17** | Stage: DATA (4/4)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Dịch bản thiết kế Pipeline thành một file mã nguồn R (R script) hoàn chỉnh.** Script này phải chạy được từ đầu đến cuối (reproducible) để biến đổi file raw thành file master data (dạng CSV) sẵn sàng cho hồi quy.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/data_3_pipeline.md
```

Hỏi người dùng (bằng tiếng Việt):
> *"Bạn đã tải được các file raw data về thư mục `data/raw/` chưa? Hãy cho tôi biết tên chính xác của các file `.csv` trong đó để tôi viết code đọc file cho chuẩn nhé."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Structure the R Script

A professional economics R script must have:
1. **Header:** Title, author, date, purpose.
2. **Setup:** Clear workspace, load libraries (`tidyverse`, `haven` if needed, `DescTools` for winsorizing).
3. **Directory paths:** Set paths relative to the R project root (e.g., `data/raw/`, `data/clean/`).
4. **Data Import:** Read the raw CSV files.
5. **Data Cleaning (Dataset by Dataset):** Rename variables, handle NAs, create new variables.
6. **Merging:** `left_join`, `inner_join` following the pipeline.
7. **Final Adjustments:** Winsorizing, deflation, dropping unnecessary columns.
8. **Export:** Save final master dataset as `.csv`.

### Step 2 — Apply Best Practices for R/dplyr

- Use `%>%` or `|>` pipe operators for readability.
- Use `mutate()` for variable creation, `case_when()` for complex logic.
- Use `rename()` to standardize primary keys before joining.
- explicitly check merge success: comment to user to check `anti_join()` to see what dropped out.
- **Never overwrite raw data.** Raw data is sacred. Output goes to `data/clean/`.

### Step 3 — Generate Output Files

Create the actual R script in the `code/` directory.

**`code/01_data_cleaning.R`**:
```R
# ==============================================================================
# Script: 01_data_cleaning.R
# Purpose: Clean and merge raw datasets to create master panel
# Stage: DATA (Skill 09)
# ==============================================================================

# 1. Setup ---------------------------------------------------------------------
rm(list = ls()) # Clear workspace
library(tidyverse)
# library(DescTools) # For Winsorize if needed

# 2. Import Data ---------------------------------------------------------------
# Ensure your working directory is the root of the research project
df_micro <- read_csv("data/raw/[file1].csv")
df_macro <- read_csv("data/raw/[file2].csv")

# 3. Clean Micro Data ----------------------------------------------------------
df_micro_clean <- df_micro %>%
  rename(
    year = [original_year_col],
    province_code = [original_prov_col],
    outcome_var = [original_y_col]
  ) %>%
  filter(!is.na(outcome_var)) %>%
  mutate(
    # Example logic
    informal_dummy = if_else(contract_type == 0, 1, 0)
  )

# 4. Clean Macro Data ----------------------------------------------------------
df_macro_clean <- df_macro %>%
  rename(
    year = [original_year],
    province_code = [original_prov]
  )

# 5. Master Merge --------------------------------------------------------------
df_master <- df_micro_clean %>%
  left_join(df_macro_clean, by = c("year", "province_code"))

# Check for unmatched rows
# missing_merge <- df_micro_clean %>% anti_join(df_macro_clean, by = c("year", "province_code"))

# 6. Final Standardization (Outliers, Deflation) -------------------------------
# df_master <- df_master %>%
#   mutate(wage_winsor = DescTools::Winsorize(wage, probs = c(0.01, 0.99), na.rm = TRUE))

# 7. Export --------------------------------------------------------------------
write_csv(df_master, "data/clean/master_panel.csv")
print("Data cleaning complete. Master file saved to data/clean/master_panel.csv")
```

Generate the explanation file in `reports/`:

**`data_4_code_explanation.md`** (English):
```markdown
# Data Code Explanation: [Topic]
Date: [YYYY-MM-DD]

## The R Script
The cleaning script has been generated at `code/01_data_cleaning.R`.

## Key Operations Performed
1. **Import:** Reads raw CSV files.
2. **Cleaning:** [Briefly explain key transformations]
3. **Merge:** Uses `left_join` on keys: [Keys].
4. **Export:** Saves final file as `master_panel.csv`.

## Instructions for User
1. Open RStudio and set your working directory to the `research/<topic>` folder.
2. Ensure the raw files exactly match the names in the script.
3. Run the script. Check the console for any errors.
4. Verify that `master_panel.csv` is created in `data/clean/`.
```

**`data_4_code_explanation_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 4 — Update `_index.md`

Change skill 09 from ⬜ → ✅.
Mark **DATA Stage: ✅ COMPLETE**.

---

## Self-check (Trước khi sang skill 10)

- [ ] File script có được đánh số thứ tự đúng (`01_...R`) và lưu ở thư mục `code/` không?
- [ ] Code R có tuân thủ phong cách `tidyverse` (dùng `%>%`, `mutate`, `left_join`) không?
- [ ] Data xuất ra có phải là định dạng `.csv` không?
- [ ] Lời giải thích `data_4_code_explanation_v.md` có hướng dẫn user cách chạy file R không?

---

## Chuyển tiếp

> ✅ Xong skill 09 — Data Code.
> 🎉 **Giai đoạn DATA hoàn thành!**
> **Bước tiếp theo:** Gọi skill **10_estimand**
> *"Chúng ta đã có file data hoàn chỉnh. Giờ là lúc bước sang GĐ EMPIRICS: phát biểu chính xác phương trình hồi quy."*

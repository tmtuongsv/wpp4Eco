---
name: pipeline
description: >
  Skill 08/17 — DATA Stage 3/4.
  Designs the blueprint for data cleaning and merging. Defines the primary
  keys, the step-by-step merge sequence, and specific rules for handling
  missing values and outliers. Output: data_3_pipeline.md.
  Call after completing skill 07_sources.
---

# 08_pipeline — Data Pipeline (Thiết kế luồng xử lý)

> **Skill 08/17** | Stage: DATA (3/4)
> ⏱ ~45 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Vẽ ra bản thiết kế (blueprint) từng bước để xử lý và gộp dữ liệu**, từ file raw gốc cho đến dataset cuối cùng dùng để chạy hồi quy. Chưa viết code, chỉ viết thuật toán/logic xử lý.

---

## Input bắt buộc

Đọc 2 file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/data_1_varmap.md
research/<tên-chủ-đề>/reports/data_2_sources.md
```

Nếu thiếu file → nhắc người dùng hoàn thành các bước trước.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define the Target Dataset Structure

Before figuring out how to merge, define what the FINAL dataset must look like:
- **Unit of observation:** What does one row represent? (e.g., 1 firm in 1 year; 1 individual in 1 month).
- **Panel structure:** Is it balanced or unbalanced? What is the `id` variable? What is the `time` variable?

### Step 2 — Design the Merge Sequence

Create a step-by-step logic flow. Rule of thumb: Start with the most granular dataset (usually the micro-data), then merge higher-level data (e.g., regional macro data) onto it.

**Key things to specify for each merge:**
- **Base dataset (Left):** e.g., VHLSS individual level
- **Using dataset (Right):** e.g., Minimum wage by district
- **Primary Keys (Join condition):** e.g., `year` AND `district_code`
- **Merge type:** In R/dplyr terms (e.g., `left_join`, `inner_join`). Usually, merging macro data onto micro data is a `left_join`.

### Step 3 — Define Cleaning Rules

Specify explicit rules for handling dirty data:
- **Missing values (NAs):** Drop them? Impute them (how)? Leave them alone?
- **Outliers:** Winsorize at 1% and 99%? Drop top 1%? (Standard in economics: Winsorize financial variables like wages/assets, do not winsorize bounded variables like age or dummy variables).
- **Inflation adjustments:** If dealing with money over multiple years, specify the base year and the CPI source used to deflate nominal values into real values.

### Step 4 — Generate Output Files

**`data_3_pipeline.md`** (English):
```markdown
# Data Pipeline: [Topic]
Date: [YYYY-MM-DD]

## 1. Target Final Dataset
- **Unit of observation (1 row =):** [...]
- **Panel ID:** [...] | **Time ID:** [...]

## 2. Merge Sequence
**Step 1: Prepare Dataset A (e.g., Worker microdata)**
- Actions: Keep target variables, rename for consistency.

**Step 2: Prepare Dataset B (e.g., Regional Policy Data)**
- Actions: Standardize region codes to match Dataset A.

**Step 3: Master Merge**
- **Base:** Dataset A
- **Using:** Dataset B
- **Keys:** `year`, `region_code`
- **Type:** `left_join`
- **Expected match rate:** 100% (investigate NAs after join)

## 3. Cleaning & Standardization Rules
- **Outliers:** [e.g., Winsorize wages at 1st and 99th percentiles]
- **Missing Data:** [e.g., Drop if core Outcome or Treatment is missing]
- **Deflation:** [e.g., Convert nominal wages to 2015 real wages using CPI]
- **Variable Construction:** [e.g., Generate `informal_dummy = 1` if `contract_type == 0`]

## 4. Output Files to Generate
- `data/clean/master_panel.csv`
```

**`data_3_pipeline_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 08 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 09)

- [ ] Unit of observation (1 dòng dữ liệu) có được định nghĩa chính xác không?
- [ ] Các khóa kết nối (Primary keys) khi gộp file có hợp lý không? (VD: tên tỉnh thường bị viết sai chính tả, nên dùng mã tỉnh - province code).
- [ ] Quy tắc xử lý outlier có tuân theo chuẩn mực kinh tế học không (winsorize thay vì drop tùy tiện)?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & informality

```
## Target Final Dataset
- 1 row = 1 worker in 1 specific year
- Panel ID: `worker_id` (if tracking individuals) or repeated cross-section.
- Time ID: `year`

## Merge Sequence
- Base: VHLSS individual dataset (cleaned)
- Using: Minimum wage by province-year dataset
- Keys: `year` and `province_code` (Do not use `province_name` due to string matching errors).
- Type: `left_join` (many workers in 1 province-year)

## Cleaning Rules
- Wages: Winsorize monthly wage at 1% and 99% within each year to handle reporting typos.
- Missing: Drop observations if employment status (Outcome) is missing.
- Deflation: Deflate all wage data to 2010 prices using GSO CPI index.
```

---

## Chuyển tiếp

> ✅ Xong skill 08 — Pipeline.
> **Bước tiếp theo:** Gọi skill **09_code**
> *"Bản thiết kế đã xong. Dựa vào đây, chúng ta sẽ bắt tay vào viết script (code) thực tế để máy tính tự động xử lý."*

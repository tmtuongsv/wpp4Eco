---
name: pipeline
skill_number: "10/20"
stage: DATA (3/4)
description: >
  Skill 10/20 — DATA Stage 3/4.
  Designs the data cleaning and merging blueprint. Defines the target
  dataset structure, merge sequence, primary keys, and explicit rules
  for missing values, outliers, and inflation adjustment.
  Output: data_3_pipeline.md + _v.md.
  Call after Skill 09 (Sources) with user verification confirmed.
dependencies:
  - reports/data_1_varmap.md
  - reports/data_2_sources.md (user verification must be confirmed)
next_skill: "11_code"
---

# Skill 10 — Pipeline (Thiết kế luồng xử lý dữ liệu)

> **Skill 10/20** | Stage: DATA (3/4)
> ⏱ ~45 phút

---

## Nhiệm vụ duy nhất

**Vẽ ra bản thiết kế (blueprint) từng bước** để xử lý và ghép nối dữ liệu từ file raw gốc đến dataset cuối cùng sẵn sàng cho hồi quy. Chưa viết code — chỉ viết logic xử lý.

---

## Input bắt buộc

```
reports/data_1_varmap.md
reports/data_2_sources.md
```

Kiểm tra: user verification phải đã hoàn thành trong `data_2_sources.md`.
Nếu chưa → nhắc người dùng quay lại Skill 09.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define the Target Dataset Structure

Before designing the merge, define what the FINAL dataset must look like:
- **Unit of observation:** What does one row represent?
- **Panel structure:** Balanced or unbalanced? What is `id`? What is `time`?
- **Expected number of observations:** Approximate N after all cleaning.

### Step 2 — Design the Merge Sequence

Rule of thumb: Start with the most granular dataset (micro-data),
then merge higher-level data onto it.

For each merge step, specify:
- **Base dataset (Left):** Name and what it contains
- **Using dataset (Right):** Name and what it contributes
- **Primary Keys:** The exact variable names to join on
- **Merge type:** `left_join` / `inner_join` / `full_join`
- **Expected match rate:** What percentage of rows should match?
- **What to do if match rate is lower than expected?**

**Key rule:** Always join on numeric codes, NEVER on string names.
Province names, firm names, and industry names have spelling variations
across datasets. Use standardized numeric codes consistently.

### Step 3 — Define Cleaning Rules

Specify explicit rules for:

**Missing Values:**
- Drop if: [condition, e.g., outcome or treatment variable is missing]
- Impute if: [only if justified — e.g., linear interpolation for GDP series]
- Leave as NA if: [e.g., optional controls]

**Outliers:**
- Winsorize at 1st and 99th percentiles: [which variables?]
- Winsorize ONLY continuous unbounded variables (wages, revenues, assets).
- NEVER winsorize: dummy variables, age, bounded indices.
- Never arbitrarily drop outliers without justification.

**Inflation Adjustment:**
- If monetary variables span multiple years: deflate to base year.
- State the CPI source explicitly (e.g., GSO CPI, World Bank CPI).
- State the base year explicitly.

**Variable Construction:**
- List all new variables to be created (e.g., `informal_dummy`, `log_wage`, `kaitz_index`).
- Define each construction rule precisely.

### Step 4 — Generate Output Files

**`reports/data_3_pipeline.md`** (English):
```markdown
# Data Pipeline: [Topic]
Date: [YYYY-MM-DD]

## 1. Target Final Dataset
- **Unit of observation (1 row =):** [...]
- **Panel ID variable:** [...] | **Time ID variable:** [...]
- **Expected N (approx):** [...]
- **Time coverage:** [XXXX–XXXX, frequency: annual/biennial]

## 2. Raw Files Expected in data/raw/
| File | Source | Contains |
|:-----|:-------|:---------|
| [filename.csv] | [Dataset name] | [Variables] |
| [filename.csv] | [Dataset name] | [Variables] |

## 3. Merge Sequence

### Step 1: Prepare [Dataset A]
- Load: `data/raw/[file].csv`
- Keep variables: [list]
- Rename for consistency: [old_name → new_name]
- Actions: [filter, recode, etc.]

### Step 2: Prepare [Dataset B]
- Load: `data/raw/[file].csv`
- Standardize join key: ensure `[key_var]` uses the same coding system as Dataset A

### Step 3: Master Merge
- **Base (Left):** Dataset A
- **Using (Right):** Dataset B
- **Keys:** `[var1]` AND `[var2]`
- **Type:** `left_join`
- **Expected match rate:** [e.g., 100% — every worker has a province]
- **Post-merge check:** Run `anti_join` to inspect unmatched rows

## 4. Cleaning Rules

### Missing Values
- **Drop if:** [outcome or treatment is NA]
- **Keep as NA:** [optional controls]

### Outliers
- **Winsorize at 1%–99%:** [variable list]
- **No winsorizing:** [dummy and bounded variable list]

### Inflation Adjustment
- **Variables to deflate:** [list]
- **Base year:** [XXXX]
- **CPI source:** [GSO / World Bank / Other]

### Variable Construction
| New Variable | Definition | Formula / Logic |
|:-------------|:-----------|:----------------|
| `informal_dummy` | 1 if informal worker | `if_else(contract_type == 0, 1, 0)` |
| `log_mw` | Log of minimum wage | `log(regional_mw)` |

## 5. Output File
- **Path:** `data/clean/master_panel.csv`
- **Approximate size:** [N rows × M columns]
```

**`reports/data_3_pipeline_v.md`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md
Change Skill 10 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
🔧 Blueprint pipeline xử lý dữ liệu:

📦 Files gốc cần có trong data/raw/:
  - [file1.csv] → [Dataset A]
  - [file2.csv] → [Dataset B]

🔗 Merge sequence:
  Bước 1: Chuẩn bị [Dataset A] — giữ [N] biến, đổi tên [key vars]
  Bước 2: Chuẩn bị [Dataset B] — chuẩn hóa [key var]
  Bước 3: left_join theo [key1] + [key2]
  → Kết quả: 1 dòng = [unit of observation]

🧹 Quy tắc làm sạch:
  - Drop nếu Y hoặc X bị missing
  - Winsorize [var list] tại 1%–99%
  - Deflate [var list] về giá năm [base year]
  - Tạo mới: [new variable list]

📁 Output: data/clean/master_panel.csv

Bạn có muốn điều chỉnh gì không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 10 — Pipeline. Bước tiếp theo: **Skill 11 — Data Code** — dịch blueprint này thành R script chạy được."*

---

## Self-check
- [ ] Unit of observation explicitly stated?
- [ ] All raw file names listed (consistent with what user downloaded)?
- [ ] Merge keys use numeric codes (not string names)?
- [ ] Winsorize list excludes dummy and bounded variables?
- [ ] If monetary variables: base year and CPI source specified?
- [ ] Variable construction rules use precise formulas?
- [ ] Cả hai file output đã lưu vào `reports/`?

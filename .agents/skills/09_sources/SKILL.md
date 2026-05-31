---
name: sources
skill_number: "09/20"
stage: DATA (2/4)
description: >
  Skill 09/20 — DATA Stage 2/4.
  Identifies specific datasets for every variable in the Var Map.
  Evaluates accessibility and feasibility. Contains a mandatory
  user verification gate for Y and X data before proceeding.
  Has explicit feedback loop back to Skill 08 if data is unavailable.
  Output: data_2_sources.md + _v.md.
  Call after Skill 08 (Var Map).
dependencies:
  - reports/data_1_varmap.md
next_skill: "10_pipeline"
---

# Skill 09 — Sources (Nguồn dữ liệu)

> **Skill 09/20** | Stage: DATA (2/4)
> ⏱ ~60 phút

---

## Nhiệm vụ duy nhất

**Chỉ ra đích danh nguồn dữ liệu** cho từng biến số, đánh giá mức độ khả thi, và xác nhận người dùng có thể thực sự lấy được data trong vòng 4 tuần không.

---

## Input bắt buộc

```
reports/data_1_varmap.md
```

---

## ⚠️ CRITICAL WARNING — HALLUCINATION RISK

Dataset accessibility information (price, request process, available years,
file format) changes frequently and varies by institution.

DO NOT present dataset information as certain facts.
Always frame accessibility information as:
"Based on available information as of [date], this dataset appears to be..."
and instruct the user to verify directly before committing.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Map Variables to Real Datasets

For each variable in the Var Map, identify the most standard dataset
used in economics research for this context.

**Common Economics Datasets by Theme:**

| Theme | Datasets |
|:------|:---------|
| Macro / Cross-Country | World Bank WDI, IMF IFS, Penn World Table (PWT) |
| US Micro | CPS, ACS, PSID, NLSY |
| Firm / Establishment (Vietnam) | VES (Vietnam Enterprise Survey — GSO) |
| Household / Labor (Vietnam) | VHLSS, LFS (Labor Force Survey — GSO) |
| Geospatial / Climate | NOAA, CHIRPS, Nighttime Lights (VIIRS) |
| Policy / Administrative | Government Gazette, thuvienphapluat.vn |
| Trade | UN Comtrade, WITS |

For each variable, state:
- Preferred dataset
- Specific module or file within that dataset (e.g., "Module 4: Employment in VHLSS 2020")
- Years available
- Unit of observation in the dataset

### Step 2 — Evaluate Accessibility

Classify each dataset:

| Code | Level | Definition |
|:-----|:------|:-----------|
| 🟢 | Public & Free | Direct download, no registration needed |
| 🟡 | Registration / Request | Free but requires academic email or formal request |
| 🟠 | Restricted / Purchase | Costs money or requires institutional connection |
| 🔴 | Unavailable | Does not exist, classified, or discontinued |

### Step 3 — Feedback Loop Check

For each Core Variable (Y and X):

**If 🟠 or 🔴:**
Trigger the feedback loop:

> *"Biến [tên biến] ([Y/X]) có vẻ cần dataset [tên dataset] ở mức 🟠/🔴. Trước khi tiếp tục, bạn có một trong ba lựa chọn:*
> *(a) Bạn đã có dataset này hoặc có thể mua/xin được trong 4 tuần → tiếp tục.*
> *(b) Dùng proxy thay thế: tôi có thể gợi ý [proxy alternative] từ dataset [tên dataset 🟢/🟡]. Quay lại Skill 08 để cập nhật Var Map.*
> *(c) Dừng pipeline và xem lại research question.*
> *Bạn chọn phương án nào?"*

**If user chooses (c):** → STOP. Pipeline cannot proceed without core data.

### Step 4 — Provide Download Instructions

For 🟢 and 🟡 datasets only, provide:
- Exact URL or portal
- Specific modules/files to look for
- File format and how to convert to `.csv` for R workflow

### Step 5 — MANDATORY VERIFICATION GATE

Before generating the output file, present this confirmation request:

```
🔒 XÁC NHẬN BẮT BUỘC TRƯỚC KHI TIẾP TỤC

Tôi đã xác định các nguồn dữ liệu dựa trên thông tin hiện có.
Tuy nhiên, thông tin về tính khả dụng thực tế (giá, quy trình xin,
năm phát hành mới nhất) có thể đã thay đổi.

Trước khi tôi tạo file output và chuyển sang bước thiết kế pipeline,
bạn vui lòng xác nhận:

□ Dataset cho Y ([tên outcome]): [tên dataset]
  → Bạn đã kiểm tra và xác nhận có thể tiếp cận?

□ Dataset cho X ([tên treatment]): [tên dataset]
  → Bạn đã kiểm tra và xác nhận có thể tiếp cận?

Gõ "đã xác nhận" để tiếp tục.
Hoặc cho tôi biết nếu có dataset nào không tiếp cận được.
```

**DO NOT proceed to Step 6 until user confirms.**
This is a hard gate — no exceptions.

### Step 6 — Generate Output Files

**`reports/data_2_sources.md`** (English):
```markdown
# Data Sources: [Topic]
Date: [YYYY-MM-DD]
User verification date: [YYYY-MM-DD]

## 1. Dataset Inventory

### Dataset 1: [Name, e.g., VHLSS 2016–2022]
- **Variables covered:** [List from Var Map]
- **Specific modules:** [e.g., Module 4: Employment and Earnings]
- **Years needed:** [e.g., 2016, 2018, 2020, 2022]
- **Unit of observation:** [Individual / Household / Firm]
- **Accessibility:** [🟢 / 🟡 / 🟠]
- **Source / Link:** [URL or agency]
- **Download instructions:** [Step-by-step or link to portal]
- **Convert to CSV:** [How to export from original format]

### Dataset 2: [Name]
[Repeat structure]

## 2. Variable–Dataset Mapping
| Variable | Role | Dataset | Accessibility | Verified? |
|:---------|:-----|:--------|:--------------|:----------|
| [Y] | Outcome | [Dataset] | 🟢/🟡/🟠 | ✅ User confirmed |
| [X] | Treatment | [Dataset] | 🟢/🟡/🟠 | ✅ User confirmed |
| [Control 1] | Control | [Dataset] | 🟢 | — |

## 3. Overall Feasibility Assessment
- **Verdict:** [🟢 GO / 🟡 CAUTION / 🔴 STOP]
- **Bottlenecks:** [Any dataset that could delay the project]
- **Fallback options:** [If primary dataset unavailable]

## 4. Merge Preview
- **Primary merge key(s):** [e.g., province_code + year]
- **Potential merge issues:** [e.g., province code system changed in 2008]
```

**`reports/data_2_sources_v.md`** (Vietnamese) — same structure, fully translated.

### Step 7 — Update _index.md
Change Skill 09 from ⬜ → ✅.
If any 🟠 dataset was accepted by user, add to Active Warnings:
"⚠️ [Dataset] requires purchase/request — confirm acquisition before Skill 11."

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
Present dataset summary, then trigger the Verification Gate (Step 5).
Only proceed to STEP D after user types "đã xác nhận".

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 09 — Sources. Dữ liệu đã được xác nhận.*
> *Bước tiếp theo: **Skill 10 — Pipeline** — thiết kế blueprint xử lý và ghép nối các file data."*

---

## Self-check
- [ ] Every core variable (Y, X) has a named dataset?
- [ ] Accessibility levels assigned with honest caveats?
- [ ] Feedback loop triggered for any 🟠/🔴 core variable?
- [ ] Verification gate completed — user has confirmed Y and X datasets?
- [ ] Download instructions provided for 🟢 and 🟡 datasets?
- [ ] Merge keys identified (using codes, not name strings)?
- [ ] Cả hai file output đã lưu vào `reports/`?

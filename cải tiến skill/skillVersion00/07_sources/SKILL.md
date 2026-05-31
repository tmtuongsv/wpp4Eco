---
name: sources
description: >
  Skill 07/17 — DATA Stage 2/4.
  Identifies specific datasets and sources for every variable mapped in
  skill 06. Evaluates accessibility, cost, and time required to obtain.
  Provides exact download instructions or links. Output: data_2_sources.md.
  Call after completing skill 06_varmap.
---

# 07_sources — Data Sources (Nguồn dữ liệu)

> **Skill 07/17** | Stage: DATA (2/4)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Chỉ ra đích danh nguồn dữ liệu** để lấy các biến số đã định nghĩa ở skill 06, đồng thời đánh giá mức độ khả thi (có lấy được trong 4 tuần không?). 

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/data_1_varmap.md
```

Nếu file không tồn tại → nhắc người dùng: *"Bạn cần hoàn thành bản đồ biến số ở skill **06_varmap** trước."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Map Variables to Real Datasets

For the list of variables in the Var Map, identify the most standard, high-quality datasets used in economics for this context.

**Common Economics Datasets by Theme:**
- *Macro/Cross-Country:* World Bank WDI, IMF IFS, Penn World Table (PWT).
- *US Micro:* CPS, ACS, PSID, NLSY.
- *Firm/Establishment (Vietnam):* VES (Vietnam Enterprise Survey - GSO).
- *Household/Labor (Vietnam):* VHLSS (Vietnam Household Living Standards Survey), LFS (Labor Force Survey).
- *Geospatial/Climate:* NOAA, CHIRPS, Nighttime Lights.

### Step 2 — Evaluate Accessibility (The Feasibility Gate)

For each proposed dataset, classify its accessibility:
1. **🟢 Public & Free:** Direct download from web (e.g., WB, FRED).
2. **🟡 Registration/Request:** Free but requires academic email or proposal (e.g., DHS, IPUMS).
3. **🟠 Paywalled/Restricted:** Costs money or requires government connections (e.g., raw VES from GSO, tax records).
4. **🔴 Unavailable:** Doesn't exist or highly classified.

> **CRITICAL RED FLAG:** If the Core Outcome (Y) or Treatment (X) variable relies on an 🟠 or 🔴 dataset, warn the user. Ask: *"Do you already have this data or can you get it within 4 weeks?"* If NO → STOP the pipeline. The identification strategy is dead without data.

### Step 3 — Provide Extraction Instructions

For 🟢 and 🟡 datasets, provide exact instructions:
- What is the URL or portal?
- What specific modules/files to look for? (e.g., "Module 4: Employment in VHLSS").
- Instruct the user to save or convert the final downloaded file into **`.csv`** format before proceeding, as required by the project's R-based workflow.

### Step 4 — Generate Output Files

**`data_2_sources.md`** (English):
```markdown
# Data Sources: [Topic]
Date: [YYYY-MM-DD]

## 1. Master Datasets Required

### Dataset 1: [Name, e.g., Vietnam Enterprise Survey (VES)]
- **Variables covered:** [List variables from Var Map]
- **Years needed:** [e.g., 2016-2022]
- **Accessibility:** [🟢 Public / 🟡 Request / 🟠 Restricted]
- **Source/Link:** [URL or agency]
- **Notes/Instructions:** [How to get it, what to watch out for]

### Dataset 2: [Name]
[Repeat structure]

## 2. Accessibility Assessment
- **Overall Feasibility:** [🟢 GO / 🟡 CAUTION / 🔴 STOP]
- **Major bottlenecks:** [e.g., "VES raw data requires purchasing from GSO"]

## 3. Merging Strategy (Preview)
- **Primary key for merging:** [e.g., Province ID, Year, Firm Tax Code]
- **Potential issues:** [e.g., Province borders changed in 2008]
```

**`data_2_sources_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 07 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 08)

- [ ] Mọi biến số quan trọng (X, Y) đều đã có nguồn dữ liệu cụ thể chưa?
- [ ] Có biến nào bị thiếu nguồn không? (Nếu có phải báo cáo ngay).
- [ ] Tính khả thi đã được đánh giá trung thực chưa? (Tránh vẽ ra những dataset mà sinh viên không thể nào mua được).
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & informality

```
### Dataset 1: Vietnam Household Living Standards Survey (VHLSS)
- Variables covered: Informality status (Y), Education, Age, Industry
- Years needed: 2016, 2018, 2020, 2022
- Accessibility: 🟠 Restricted / Purchase
- Source/Link: GSO Vietnam (General Statistics Office)
- Notes: Requires purchasing the microdata from GSO. Cost is ~2-3 million VND
  per year. Must request the "Employment Module" specifically.

### Dataset 2: Regional Minimum Wage Decrees (Nghi Dinh)
- Variables covered: Minimum wage levels by Region I, II, III, IV (X)
- Years needed: 2016-2022
- Accessibility: 🟢 Public & Free
- Source/Link: thuvienphapluat.vn
- Notes: Manual data entry required. Must map district codes to Region I-IV status.
```

---

## Chuyển tiếp

> ✅ Xong skill 07 — Data Sources.
> **Bước tiếp theo:** Gọi skill **08_pipeline**
> *"Nếu bạn đã nắm chắc cách lấy dữ liệu, chúng ta sẽ thiết kế bản vẽ kỹ thuật (Pipeline) để ghép nối các file dữ liệu này lại với nhau."*

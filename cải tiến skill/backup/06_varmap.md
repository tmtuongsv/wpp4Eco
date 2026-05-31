---
name: varmap
description: >
  Skill 06/17 — DATA Stage 1/4.
  Maps out every single variable needed to execute the identification
  strategy from the Pitch. Categorizes into Treatment, Outcome, Controls,
  and Mechanism variables. Output: data_1_varmap.md.
  Call after completing skill 05_pitch.
---

# 06_varmap — Variable Map (Bản đồ biến số)

> **Skill 06/17** | Stage: DATA (1/4)
> ⏱ ~45 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Xây dựng bản đồ chi tiết của TẤT CẢ các biến số cần thiết** để chạy mô hình thực nghiệm (từ Outcome, Treatment, đến các Controls và Mechanism). Chưa quan tâm đến việc lấy data ở đâu, chỉ quan tâm *cần cái gì*.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/position_3_pitch.md
```

Nếu file không tồn tại → nhắc người dùng: *"Bạn cần hoàn thành bản Pitch ở skill **05_pitch** trước."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Deconstruct the Identification Strategy

Based on the Pitch, identify the EXACT variables needed to run the main regression.

**1. Main Variables:**
- **Outcome (Y):** What exactly are we measuring? (e.g., informal employment status, firm TFP, test scores).
- **Treatment (X / D):** How is the policy shock or treatment status defined? (e.g., regional minimum wage level, dummy for post-2024, distance to border).
- **Instrument (Z) / Running Var:** If IV or RDD, what is the exact assignment variable?

**2. Covariates / Controls (C):**
- What variables MUST be controlled for to satisfy the identification assumption?
- What variables are good to include to improve precision (reduce residual variance)?
- *Crucial filter:* Do NOT include "bad controls" (variables that are themselves affected by the treatment).

**3. Mechanism Variables (M):**
- If the Pitch includes a mechanism gap, what variables are needed to test it?

**4. Heterogeneity / Grouping Variables (G):**
- Demographics, firm sizes, geographic regions needed to split the sample.

---

### Step 2 — Define Measurement for Each Variable

For every identified variable, define:
- **Ideal Concept:** What we want in theory (e.g., "True informal status").
- **Observable Proxy:** How it is typically measured in real datasets (e.g., "Does not have a social insurance contract").
- **Level of Observation:** Individual, Firm, District, Province, State?
- **Frequency:** Yearly, Monthly, Quarterly?

---

### Step 3 — Generate Output Files

**`data_1_varmap.md`** (English):
```markdown
# Variable Map: [Topic]
Date: [YYYY-MM-DD]

## 1. Core Variables (Y, X, Z)
| Role | Concept | Observable Proxy | Level |
|:-----|:--------|:-----------------|:------|
| Outcome (Y) | [...] | [...] | [...] |
| Treatment (X) | [...] | [...] | [...] |
| [Instrument Z] | [...] | [...] | [...] |

## 2. Essential Controls (To block OVB)
| Variable | Why needed? | Observable Proxy | Level |
|:---------|:------------|:-----------------|:------|
| [...] | [...] | [...] | [...] |
| [...] | [...] | [...] | [...] |

## 3. Bad Controls (DO NOT INCLUDE)
- **[Variable]**: Why it's a bad control (e.g., it is an outcome of the treatment).

## 4. Mechanism & Heterogeneity
| Variable | Purpose | Observable Proxy | Level |
|:---------|:--------|:-----------------|:------|
| [...] | [Test channel / Split sample] | [...] | [...] |

## Summary of Data Geometry
- **Level of observation:** [e.g., Worker-level within Province]
- **Time dimension:** [e.g., Annual, 2016-2022]
```

**`data_1_varmap_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 4 — Update `_index.md`

Change skill 06 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 07)

- [ ] Đã phân biệt rõ giữa "Khái niệm lý thuyết" và "Biến proxy có thể quan sát được" chưa?
- [ ] Có biến nào bị liệt vào dạng "Bad control" (hậu quả của treatment) mà vô tình đưa vào mục Controls không?
- [ ] Cấu trúc data (Level of observation) có đồng nhất không? (Tránh tình trạng trộn lẫn dữ liệu cá nhân và quốc gia mà không có link).
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & informality

```
## 1. Core Variables
| Role | Concept | Observable Proxy | Level |
|:-----|:--------|:-----------------|:------|
| Outcome | Informality | Dummy: 1 if no social insurance contract, 0 otherwise | Worker |
| Treatment | MW Shock | Kaitz index (Regional MW / Median provincial wage) | Province-Year |

## 2. Essential Controls
| Variable | Why needed? | Observable Proxy | Level |
|:---------|:------------|:-----------------|:------|
| Edu | Affects both wage and informality | Years of schooling | Worker |
| Prov GDP | Controls for regional shocks | Provincial GDP growth rate | Province-Year |

## 3. Bad Controls (DO NOT INCLUDE)
- Current Wage: It is directly affected by the Minimum Wage policy. Controlling for it will block the main causal pathway.
```

---

## Chuyển tiếp

> ✅ Xong skill 06 — Var Map.
> **Bước tiếp theo:** Gọi skill **07_sources**
> *"Chúng ta đã biết cần những biến gì. Bây giờ sẽ đi lùng sục xem tải những dữ liệu này ở đâu ra."*

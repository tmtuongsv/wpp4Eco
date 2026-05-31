---
name: varmap
skill_number: "08/20"
stage: DATA (1/4)
description: >
  Skill 08/20 — DATA Stage 1/4.
  Maps every variable needed to execute the identification strategy:
  Outcome, Treatment, Instrument/Running Var, Controls, Mechanism,
  Heterogeneity. Explicitly flags bad controls.
  Output: data_1_varmap.md + _v.md.
  Call after Skill 07 (Pitch). Has feedback loop with Skill 09.
dependencies:
  - reports/position_3_pitch.md
next_skill: "09_sources"
---

# Skill 08 — Var Map (Bản đồ biến số)

> **Skill 08/20** | Stage: DATA (1/4)
> ⏱ ~45 phút

---

## Nhiệm vụ duy nhất

**Xây dựng bản đồ chi tiết của TẤT CẢ biến số cần thiết.** Chưa quan tâm lấy data ở đâu — chỉ quan tâm *cần cái gì* và *đo lường thế nào*.

---

## Input bắt buộc

```
reports/position_3_pitch.md
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Deconstruct the Identification Strategy

**1. Core Variables:**
- **Outcome (Y):** Exact measure? Level of observation? (worker, firm, province)
- **Treatment (X/D):** How is treatment status defined exactly?
- **Instrument (Z) / Running Variable:** If IV or RDD.

**2. Controls (C):**
- Variables that MUST be controlled to satisfy identification assumption.
- Variables that help precision (reduce residual variance).
- CRITICAL: Do NOT include bad controls (variables affected by treatment).

**3. Mechanism Variables (M):**
- Variables needed to test the causal channel.

**4. Heterogeneity / Grouping Variables (G):**
- Demographics, firm characteristics, geographic splits for sub-group analysis.

### Step 2 — Define Measurement for Each Variable

For every variable:
- **Ideal Concept:** What we want in theory
- **Observable Proxy:** How it's typically measured in real data
- **Level of Observation:** Individual / Firm / District / Province
- **Frequency:** Annual / Monthly / Quarterly

### Step 3 — Bad Controls Audit

Review every proposed control variable and ask:
"Could this variable itself be affected by the treatment?"
If YES → it is a bad control. Including it will bias the estimate
by blocking the causal pathway.

Common bad controls in labor economics:
- Current wage (outcome of MW policy)
- Hours worked (outcome of employment policy)
- Firm size (outcome of productivity treatment)

### Step 4 — Generate Output Files

**`reports/data_1_varmap.md`** (English):
```markdown
# Variable Map: [Topic]
Date: [YYYY-MM-DD]

## Data Geometry
- **Unit of observation (1 row =):** [e.g., worker in province-year]
- **Panel structure:** [Balanced / Unbalanced / Repeated cross-section]
- **Time dimension:** [Years: XXXX–XXXX, Frequency: Annual]

## 1. Core Variables
| Role | Concept | Observable Proxy | Level | Frequency |
|:-----|:--------|:-----------------|:------|:----------|
| Outcome (Y) | [...] | [...] | [...] | [...] |
| Treatment (X) | [...] | [...] | [...] | [...] |
| [Instrument Z / Running Var] | [...] | [...] | [...] | [...] |

## 2. Essential Controls (Required for Identification)
| Variable | Why needed (what OVB does it block?) | Observable Proxy | Level |
|:---------|:-------------------------------------|:-----------------|:------|
| [...] | [...] | [...] | [...] |

## 3. Precision Controls (Helpful but not required)
| Variable | Purpose | Observable Proxy | Level |
|:---------|:--------|:-----------------|:------|
| [...] | [...] | [...] | [...] |

## 4. BAD CONTROLS — DO NOT INCLUDE
| Variable | Why it's a bad control |
|:---------|:-----------------------|
| [Variable] | [It is an outcome of the treatment — including it blocks the causal channel] |

## 5. Mechanism & Heterogeneity Variables
| Variable | Purpose | Observable Proxy | Level |
|:---------|:--------|:-----------------|:------|
| [...] | [Test channel / Split sample] | [...] | [...] |
```

**`reports/data_1_varmap_v.md`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md
Change Skill 08 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📊 Bản đồ biến số:

Cấu trúc data: [1 dòng = X trong Y-year]

🎯 Biến cốt lõi:
  Y (Outcome): [Concept] → đo bằng [Proxy]
  X (Treatment): [Concept] → đo bằng [Proxy]
  [Z nếu có]

✅ Controls cần thiết: [N biến]
⚠️  BAD CONTROLS cần loại: [Tên biến] — vì [lý do]
🔬 Biến mechanism/heterogeneity: [N biến]

Bạn có muốn thêm/bỏ biến nào không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 08 — Var Map. Bước tiếp theo: **Skill 09 — Sources** — tìm nguồn data cụ thể cho từng biến."*

---

## Feedback Loop Note

Skill 08 and Skill 09 have a feedback loop:
If Skill 09 cannot find data for a core variable, control back to Skill 08
to redefine the proxy measurement before proceeding.

---

## Self-check
- [ ] Unit of observation explicitly defined?
- [ ] Bad controls listed in a separate section?
- [ ] Each control has an explanation of WHAT OVB it blocks?
- [ ] Mechanism variables distinguished from precision controls?
- [ ] Cả hai file output đã lưu vào `reports/`?

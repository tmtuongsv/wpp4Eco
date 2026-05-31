---
name: crowd-check
description: >
  Skill 00/17 — SCOUT Stage 1/3.
  Evaluates the competitive landscape of an economics research niche:
  Red/Orange/Blue Ocean, trend, key authors, presence in AER/QJE/JPE.
  Output: scout_1_crowd.md. Call when user has a new topic and wants
  to know whether to proceed.
---

# 00_crowd — Crowd Check

> **Skill 00/17** | Stage: SCOUT (1/3)
> ⏱ ~45 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Đánh giá mức độ cạnh tranh của ngách nghiên cứu** — không làm gì khác trong skill này.

---

## Input

Người dùng cung cấp: **Chủ đề nghiên cứu** (1–3 câu mô tả).

Nếu chủ đề quá rộng, hỏi lại bằng tiếng Việt:
> *"Bạn muốn nghiên cứu khía cạnh cụ thể nào? Ví dụ: tác động chính sách X đến Y, hoặc mối quan hệ giữa A và B trong bối cảnh Z?"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Initialize Project Directory

Derive a kebab-case folder name from the topic:
- "Minimum wage and employment Vietnam" → `minimum-wage-employment-vietnam`
- "CBDC và hành vi gửi tiết kiệm" → `cbdc-savings-behavior`

Create the following directory structure under `research/<topic-name>/`:
```
├── _index.md
├── references.bib
├── pdf/
├── data/raw/  data/clean/  data/final/
├── code/
├── output/tables/  output/figures/
└── reports/
```
Initialize `_index.md` with all 18 steps marked as ⬜.

---

### Step 2 — Competitive Landscape Analysis

Evaluate along 4 dimensions:

**A. Overall Competition Level:**
| Level | Definition | Implication for ECR |
|:------|:-----------|:--------------------|
| 🔴 Red Ocean | Many strong groups; recent AER/QJE/JPE papers on exact topic | High risk — needs exceptional angle |
| 🟠 Orange Ocean | Moderate competition; top-5 papers are 3+ years old | Feasible if a genuinely new angle exists |
| 🟢 Blue Ocean | Few papers; context-specific gap not yet studied | Best opportunity for ECR |

**B. Trend Assessment:** Rising ↑ / Stable → / Declining ↓
- Check publication velocity over the last 5 years in the field.

**C. Key Groups/Authors (3–5):**
- Who "owns" this niche?
- Are they in institutions the user can realistically compete with?

**D. Top-5 Journal Presence (last 2 years):**
- Scan AER, QJE, JPE, REStud, Econometrica for recent papers.
- If YES → 🟠 or 🔴 flag, raise caution.

---

### Step 3 — Verdict Logic

| Verdict | Condition | Action |
|:--------|:----------|:-------|
| **GO** | Blue/Orange + Rising/Stable trend | Proceed to skill 01 |
| **CAUTION** | Orange + recent top-5 paper | Proceed but warn user to differentiate clearly |
| **NO-GO** | Red Ocean + many strong groups + Declining | Suggest 2–3 alternative topics |

If NO-GO: Suggest 2–3 alternative sub-topics in the same field with better competitive positioning.

---

### Step 4 — Generate Output Files

Write two files to `research/<topic-name>/reports/`:

**`scout_1_crowd.md`** (English):
```markdown
# Crowd Check: [Topic]
Date: [YYYY-MM-DD]

## Competition Level: [🔴 Red / 🟠 Orange / 🟢 Blue Ocean]
## Trend: [Rising ↑ / Stable → / Declining ↓]

## Top-5 Journal Presence (last 2 years)
- [Journal]: [Title, Author, Year]

## Key Research Groups / Authors
1. [Name] — [Institution] — [Research focus]
2. ...

## Verdict: [GO / CAUTION / NO-GO]
Reason: [...]
Main opportunity (if GO/CAUTION): [...]
Suggested alternatives (if NO-GO): [...]
```

**`scout_1_crowd_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 00 from ⬜ → ✅. Fill in topic name and verdict.

---

## Self-check (Trước khi sang skill 01)

- [ ] Đã xác định được ngách là Red/Orange/Blue Ocean chưa?
- [ ] Đã biết ai đang là nhóm nghiên cứu chủ chốt chưa?
- [ ] Đã có verdict GO/CAUTION/NO-GO rõ ràng chưa?
- [ ] Thư mục `research/<tên-chủ-đề>/` đã được tạo chưa?
- [ ] Cả hai file `scout_1_crowd.md` và `scout_1_crowd_v.md` đã có chưa?

---

## Ví dụ mẫu

**Chủ đề:** Tác động tăng lương tối thiểu đến việc làm — Việt Nam

```
Competition: 🟠 Orange Ocean
- International: Dube (2010 AER), Cengiz (2019 QJE) — very strong, but US-focused
- Vietnam: ~4 Scopus papers (2019–2023) — weak identification, no AER/QJE
- Trend: Rising ↑ (Vietnam 2024 MW increase → high policy relevance)
- Key authors: Arindrajit Dube (UMass), Kata Harasztosi (ECB)

Verdict: GO
Opportunity: Vietnam's dual formal/informal labor market provides
a context not yet studied with credible causal identification.
```

---

## Chuyển tiếp

> ✅ Xong skill 00 — Crowd Check.
> **Bước tiếp theo:** Gọi skill **01_id-check**
> *"Chúng ta sẽ kiểm tra xem có identification strategy khả thi không — đây là bước quan trọng nhất của cả quá trình."*

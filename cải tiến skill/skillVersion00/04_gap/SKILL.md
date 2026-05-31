---
name: gap-finder
description: >
  Skill 04/17 — POSITION Stage 2/3.
  Cross-analyses 3 Key Papers to identify and classify micro-gaps:
  Extension, Mechanism, Heterogeneity, or Methodological. Scores each gap
  on feasibility (Quick win / Medium / High risk) and recommends the
  priority gap with a credible identification path.
  Output: position_2_gaps.md. Call after completing skill 03_autopsy.
---

# 04_gap — Gap Finder

> **Skill 04/17** | Stage: POSITION (2/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Phân tích chéo 3 bài báo đã giải phẫu → xác định lỗ hổng → xếp hạng theo khả thi → chọn 1 Gap ưu tiên.**

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/position_1_autopsy.md
```

Nếu file không tồn tại → nhắc người dùng: *"Bạn cần chạy skill **03_autopsy** trước."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Cross-Paper Analysis

Based on the autopsy, systematically identify:

**A. Common Challenges:**
What limitations appear across all 3 papers? These are the most promising gaps because multiple established papers couldn't solve them.
- Example: All three rely on US/EU data → informal sector in developing countries is unexplored.

**B. Contradictions:**
Do any papers find conflicting results? If so, why? A gap exists in explaining the contradiction.
- Example: Paper A finds negative employment effect; Paper B finds zero → gap in understanding heterogeneity by formality status.

**C. Unexplored Dimensions:**
What aspects of the phenomenon have none of the papers addressed?
- Example: All papers measure short-run effects; long-run equilibrium is unknown.

---

### Step 2 — Classify Gaps into 4 Types

| Type | Description | ECR Feasibility |
|:-----|:-----------|:----------------|
| **Extension** | Apply the same question to a new context where results might differ. | High — if context is genuinely distinctive |
| **Mechanism** | Uncover the causal channel (Why does X → Y?). | Medium — requires more granular data |
| **Heterogeneity** | Show how effects vary across sub-groups. | High — feasible if microdata is available |
| **Methodological** | Improve on the identification strategy of prior papers. | Low/Medium — requires advanced econometrics |

---

### Step 3 — Assess Feasibility of Each Gap

For each identified gap, evaluate:

**🟢 Quick Win:** Clear identification path + accessible data + achievable in 3–4 months.
**🟡 Medium Effort:** Identification possible but requires extra data effort or assumption; 6–8 months.
**🔴 High Risk:** Major data or identification barriers; not recommended for ECR without strong support.

**Critical filter — Identification Gate:**
> Every gap MUST have a credible identification path before being accepted.
> A gap with "we just need better data" and no quasi-experimental variation is NOT a valid gap — it is a data wish.

---

### Step 4 — Rank and Recommend Priority Gap

Select the top gap that optimally balances:
1. **Contribution** — Is it genuinely new and important?
2. **Publishability** — Is it at the right journal level for an ECR?
3. **Feasibility** — Can this ECR actually execute it?

Recommend clearly and state the reasoning (in Vietnamese to user).

---

### Step 5 — Generate Output Files

**`position_2_gaps.md`** (English):
```markdown
# Gap Finder: [Topic]
Date: [YYYY-MM-DD]

## Cross-Paper Analysis
- Common challenges: [...]
- Conflicting findings: [Paper A vs Paper B — why: ...]
- Unexplored dimensions: [...]

## Identified Gaps

### 🟢 Gap 1: [Short descriptive name] — Type: [Extension/Mechanism/Heterogeneity/Methodological]
- **What hasn't been done:** [...]
- **Why it exists:** [Data unavailability / context-specific / recently feasible / overlooked]
- **Identification path:** [How to credibly estimate this? What is the source of variation?]
- **Data required:** [Specific dataset]
- **Value if solved:** [Contribution to literature]

### 🟡 Gap 2: [...]
[Repeat structure]

### 🔴 Gap 3: [...]
[Repeat structure]

## Recommendation
**Priority Gap:** Gap #[N]
**Reason:** [Why this is the best choice for an ECR — balance of contribution, publishability, and feasibility]
**Proposed approach:** [Brief identification + data strategy]
```

**`position_2_gaps_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 6 — Update `_index.md`

Change skill 04 from ⬜ → ✅. Note the selected gap type and identification approach.

---

## Self-check (Trước khi sang skill 05)

- [ ] Các gaps có thực sự là lỗ hổng, không chỉ là "chưa có ai làm ở VN" thiếu lý do tại sao VN khác biệt?
- [ ] Mỗi gap đều có identification path rõ ràng (nguồn variation cụ thể)?
- [ ] Gap ưu tiên có phải 🟢 hoặc 🟡 không (phù hợp với ECR)?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & employment

```
### 🟢 Gap 1: Formal-to-Informal Transition — Type: Extension + Mechanism
- What hasn't been done: US papers (CPS) cannot cleanly identify
  formal vs. informal employment transitions due to data limitations.
  No causal study exists for Vietnam's dual labor market.
- Why it exists: Only recently has VHLSS been designed to capture
  informal sector status at the worker level.
- Identification path: Staggered DiD using regional MW increases
  across Vietnam provinces (2016–2022), comparing formal and informal
  employment transitions using VHLSS panel.
- Data: VHLSS 2016, 2018, 2020, 2022 — publicly available from GSO.
- Value: First causal evidence on MW-informality nexus in a developing
  country with large informal sector. Directly policy-relevant for
  Vietnam's 2024 MW reform debate.

Recommendation: Priority Gap = Gap 1
Reason: Data is accessible, identification is credible, JDE/World
Development are realistic targets for an ECR.
```

---

## Chuyển tiếp

> ✅ Xong skill 04 — Gap Finder.
> **Bước tiếp theo:** Gọi skill **05_pitch**
> *"Gap đã chọn. Bây giờ chúng ta đóng gói ý tưởng thành bản Pitch 12 điểm để trình bày với advisor hoặc đồng tác giả."*

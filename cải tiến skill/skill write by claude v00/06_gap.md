---
name: gap-finder
skill_number: "06/20"
stage: POSITION (2/3)
description: >
  Skill 06/20 — POSITION Stage 2/3.
  Cross-analyzes 3 Key Papers to identify and classify micro-gaps:
  Extension, Mechanism, Heterogeneity, or Methodological. Scores each
  gap on feasibility and recommends the priority gap.
  Output: position_2_gaps.md + _v.md.
  Call after Skill 05 (Autopsy).
dependencies:
  - reports/position_1_autopsy.md
next_skill: "07_pitch"
---

# Skill 06 — Gap Finder (Tìm lỗ hổng)

> **Skill 06/20** | Stage: POSITION (2/3)
> ⏱ ~60 phút

---

## Nhiệm vụ duy nhất

**Phân tích chéo 3 bài đã giải phẫu → xác định lỗ hổng → xếp hạng → chọn 1 Gap ưu tiên.**

---

## Input bắt buộc

```
reports/position_1_autopsy.md
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Cross-Paper Analysis

From the autopsy output, identify:

**A. Common Challenges:**
Limitations appearing across all 3 papers — most promising because
multiple established papers couldn't solve them.

**B. Contradictions:**
Conflicting results across papers → gap in explaining the contradiction.

**C. Unexplored Dimensions:**
Aspects none of the papers addressed at all.

### Step 2 — Classify Gaps into 4 Types

| Type | Description | ECR Feasibility |
|:-----|:------------|:----------------|
| **Extension** | Apply same question to new context where results may differ | High — if context is genuinely distinctive |
| **Mechanism** | Uncover the causal channel (Why does X → Y?) | Medium — needs more granular data |
| **Heterogeneity** | Show how effects vary across sub-groups | High — feasible if microdata available |
| **Methodological** | Improve on prior identification strategy | Low/Medium — requires advanced econometrics |

### Step 3 — Assess Feasibility of Each Gap

**🟢 Quick Win:** Clear ID path + accessible data + achievable in 3–4 months.
**🟡 Medium Effort:** ID possible but extra data effort required; 6–8 months.
**🔴 High Risk:** Major data or ID barriers; not recommended for ECR.

**Critical filter — Identification Gate:**
Every gap MUST have a credible identification path.
"We just need better data" is NOT a gap — it is a data wish.

### Step 4 — Rank and Recommend

Select the top gap balancing:
1. Contribution (genuinely new and important?)
2. Publishability (right journal level for ECR?)
3. Feasibility (can this ECR actually execute it?)

### Step 5 — Generate Output Files

**`reports/position_2_gaps.md`** (English):
```markdown
# Gap Finder: [Topic]
Date: [YYYY-MM-DD]

## Cross-Paper Analysis
- **Common challenges:** [...]
- **Contradictions:** [Paper A vs Paper B — why: ...]
- **Unexplored dimensions:** [...]

## Identified Gaps

### 🟢 Gap 1: [Short name] — Type: [Extension/Mechanism/Heterogeneity/Methodological]
- **What hasn't been done:** [...]
- **Why it exists:** [Data unavailability / context-specific / recently feasible]
- **Identification path:** [Specific source of variation]
- **Data required:** [Specific dataset + accessibility]
- **Value if solved:** [Contribution to literature]

### 🟡 Gap 2: [...]

### 🔴 Gap 3: [...]

## Recommendation
**Priority Gap:** Gap #[N]
**Reason:** [Balance of contribution, publishability, and feasibility]
```

**`reports/position_2_gaps_v.md`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
Change Skill 06 from ⬜ → ✅. Note selected gap type.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
🔍 Tôi tìm được [N] lỗ hổng tiềm năng:

🟢 Gap 1: [Tên] ([Loại])
   → [1 câu mô tả]
   → ID path: [Nguồn variation cụ thể]

🟡 Gap 2: [Tên] ([Loại])
   → [1 câu mô tả]

🔴 Gap 3: [Tên] ([Loại])
   → [1 câu mô tả] (không khuyến nghị vì [lý do])

💡 Gợi ý ưu tiên: Gap 1 — vì [lý do cụ thể].

Bạn đồng ý với lựa chọn này không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 06 — Gap Finder. Bước tiếp theo: **Skill 07 — Pitch**."*

---

## Self-check
- [ ] Các gaps có identification path cụ thể (không phải "cần thêm data")?
- [ ] Gap ưu tiên là 🟢 hoặc 🟡?
- [ ] Lý do chọn gap có giải thích rõ tại sao phù hợp với ECR?
- [ ] Cả hai file output đã lưu vào `reports/`?

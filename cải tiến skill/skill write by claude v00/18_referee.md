---
name: referee
skill_number: "18/20"
stage: FINALIZE (1/2)
description: >
  Skill 18/20 — FINALIZE Stage 1/2.
  Simulates peer review from 3 perspectives: Econometrician (attacks
  identification), Field Expert (attacks contribution), Editor (attacks
  clarity and fit). Generates Defense Strategy Table and patches draft.
  Output: final_referee_shield.md + _v.md.
  Call after Skill 17 (Body).
dependencies:
  - reports/draft_intro.qmd
  - reports/draft_body.qmd
  - reports/empirics_4_robust.qmd
next_skill: "19_submit"
---

# Skill 18 — Referee Shield (Giả lập phản biện)

> **Skill 18/20** | Stage: FINALIZE (1/2)
> ⏱ ~90 phút

---

## Nhiệm vụ duy nhất

**Đóng vai 3 phản biện khác nhau và tấn công bài báo từ mọi góc độ** trước khi nộp — sau đó tổng hợp thành Defense Strategy Table và đề xuất các đoạn vá cụ thể.

---

## Input bắt buộc

```
reports/draft_intro.qmd
reports/draft_body.qmd
reports/empirics_4_robust.qmd
```

Hỏi người dùng:
> *"Tôi sắp tấn công bài báo của bạn như 3 reviewer thật sự. Bạn đang nhắm tạp chí nào? Mức kỳ vọng của tạp chí sẽ quyết định mức độ khắt khe."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Referee #1: The Econometrician

**Role:** Attacks identification only. Does not care about the topic.
Does not care about policy relevance.

Attack angles to cover:
- Is the key identifying assumption (Parallel Trends / Exclusion Restriction /
  Continuity) credibly satisfied in THIS specific context?
- Any evidence of pre-trends from the event study?
- Is clustering level appropriate?
- Could a concurrent policy (policy contamination) explain the result?
- If staggered DiD: is heterogeneous treatment effect bias addressed?
- Are standard errors sufficiently conservative?

Format: 3–5 objections, each as:
```
[R1-OBJ-01] "[State the objection as the reviewer would write it — in first person,
skeptical tone, citing specific concerns about THIS paper]"
→ Severity: 🔴 Fatal / 🟠 Major / 🟡 Minor
→ Defense: [Specific action to take: add analysis X, rewrite paragraph Y,
   add footnote Z, run additional robustness check]
```

### Step 2 — Referee #2: The Field Expert

**Role:** Knows every paper in this niche. Will catch overclaims and
missed literature. Cares deeply about contribution being overstated.

Attack angles to cover:
- Is the literature review complete? What recent papers were missed?
- Is the contribution overstated relative to what the design can deliver?
- Is the causal mechanism explained convincingly or just asserted?
- Do the policy recommendations match the actual magnitude of findings?
- Are there alternative explanations for the result that aren't addressed?

Format: Same 3–5 objections + defense structure.

### Step 3 — Referee #3: The Editor

**Role:** Assesses fit, clarity, and "is this interesting enough for our readers?"
Does not read past the Introduction if it fails to engage.

Attack angles to cover:
- Does the Introduction hook a non-specialist reader in paragraph 1?
- Is the headline finding stated clearly and early enough?
- Is the paper too long (most top field journals: 40 pages maximum)?
- Does this paper genuinely fit this journal's scope?
- Is the writing professional, precise, and free of jargon overload?

Format: Same 3–5 objections + defense structure.

### Step 4 — Synthesize Defense Strategy Table

**`reports/final_referee_shield.md`** (English):
```markdown
# Referee Shield: [Topic]
Date: [YYYY-MM-DD]
Target Journal: [Journal Name]

## Defense Strategy Table

| ID | Referee | Objection Summary | Severity | Defense Action | Status |
|:---|:--------|:------------------|:---------|:---------------|:-------|
| R1-01 | Econometrician | [Short description] | 🔴 Fatal | [Specific action] | ⬜ |
| R1-02 | Econometrician | [Short description] | 🟠 Major | [Specific action] | ⬜ |
| R2-01 | Field Expert | [Short description] | 🟠 Major | [Specific action] | ⬜ |
| R3-01 | Editor | [Short description] | 🟡 Minor | [Specific action] | ⬜ |

## Priority Action List

🔴 FATAL (must fix before submission):
1. [ID] — [Short description] — [Action]

🟠 MAJOR (strongly recommended):
1. [ID] — [Short description] — [Action]

🟡 MINOR (nice to have):
1. [ID] — [Short description] — [Action]

## Patch Suggestions

### Patch for [R1-01]:
**Where to insert:** [Section X, after paragraph Y]
**Draft text:**
> [The exact paragraph or sentence to add]
```

**`reports/final_referee_shield_v.md`** (Vietnamese) — same structure, fully translated.

### Step 5 — Auto-Generate Patches for Fatal Issues

For every 🔴 Fatal issue: generate the specific analysis, paragraph, or
table needed to address it, and tell the user exactly where in the
manuscript to insert it.

Do not leave 🔴 issues with only "the author should address this."
Always provide the specific fix.

### Step 6 — Update _index.md
Change Skill 18 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
⚔️ Kết quả giả lập phản biện:

Referee 1 (Econometrician): [N] objections
  🔴 Fatal: [N] | 🟠 Major: [N] | 🟡 Minor: [N]

Referee 2 (Field Expert): [N] objections
  🔴 Fatal: [N] | 🟠 Major: [N] | 🟡 Minor: [N]

Referee 3 (Editor): [N] objections
  🔴 Fatal: [N] | 🟠 Major: [N] | 🟡 Minor: [N]

🚨 Ưu tiên xử lý ngay (🔴 Fatal):
1. [R1-01] [Mô tả] → Tôi đã chuẩn bị đoạn vá cụ thể
2. [R2-01] [Mô tả] → Tôi đã chuẩn bị đoạn vá cụ thể

Bạn có muốn xem chi tiết từng objection không,
hay chúng ta bắt đầu với các patch cho 🔴 trước?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 18 — Referee Shield. Bước tiếp theo: **Skill 19 — Submit** — đóng gói hồ sơ nộp bài hoàn chỉnh."*

---

## Self-check
- [ ] 3 distinct referee voices (Econometrician / Field Expert / Editor)?
- [ ] Each objection includes specific defense action (not "author should address")?
- [ ] 🔴 Fatal issues have draft patches generated?
- [ ] Severity levels assigned for all objections?
- [ ] Cả hai files đã lưu vào `reports/`?

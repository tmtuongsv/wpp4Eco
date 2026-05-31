---
name: intro
skill_number: "16/20"
stage: WRITER (1/2)
description: >
  Skill 16/20 — WRITER Stage 1/2.
  Writes the Introduction section following the AER/QJE 6-paragraph
  structure. Extracts the headline number from empirics outputs.
  Output: draft_intro.qmd + _v.qmd.
  Call after Skill 15 (Robust) with robust result confirmed.
dependencies:
  - reports/position_2_gaps.md
  - reports/position_3_pitch.md
  - reports/empirics_3_regress.qmd
  - reports/empirics_4_robust.qmd
next_skill: "17_body"
---

# Skill 16 — Intro (Viết Mở Bài)

> **Skill 16/20** | Stage: WRITER (1/2)
> ⏱ ~90 phút
> ⚠️ **Editor quyết định reject hay send for review chỉ dựa trên phần này.**

---

## Nhiệm vụ duy nhất

**Viết phần Introduction của bài báo** theo đúng cấu trúc 6 đoạn chuẩn AER/QJE. Mỗi câu phải có lý do tồn tại.

---

## Input bắt buộc

```
reports/position_2_gaps.md
reports/position_3_pitch.md
reports/empirics_3_regress.qmd
reports/empirics_4_robust.qmd
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Extract the Headline Number

Before writing a single word, read `empirics_3_regress.qmd` and
`empirics_4_robust.qmd` to extract the actual main result.

Present to user for confirmation:
> *"Từ kết quả hồi quy, tôi thấy kết quả chính là: β = [value], p < [threshold].*
> *Diễn giải: [plain language interpretation].*
> *Đây có phải headline number bạn muốn dùng trong Introduction không, hay bạn muốn highlight kết quả khác?"*

Do NOT write the Introduction until the user confirms the headline number.

### Step 2 — The 6-Paragraph Structure

**Paragraph 1 — The Hook (Why Does This Matter?)**
- Open with a striking fact, statistic, or policy question that establishes importance.
- Must convince any educated reader — not just specialists — that this question matters.
- Last sentence: state the research question in exactly ONE sentence.
- Length: 3–4 sentences.

**Paragraph 2 — Preview of Findings (Punchline)**
- State the headline result IMMEDIATELY. Do NOT bury it.
- Include: direction, magnitude, statistical confidence, and robustness.
- Template: "We find that a [X]% increase in [treatment] [reduces/increases]
  [outcome] by [Y] [units/pp], a [Z]% change relative to the baseline mean.
  This effect is robust to [key robustness checks] and is concentrated among
  [key sub-group if applicable]."
- Length: 2–3 sentences.

**Paragraph 3 — What We Do and How (Method Credibility)**
- Describe the data and identification strategy in 3–5 sentences.
- This is where credibility is established with the editor.
- Must name the dataset, the source of variation, and the comparison being made.

**Paragraph 4 — Why Should Anyone Believe You? (Validity)**
- Pre-empt the most obvious criticism.
- Briefly explain how the key assumption was tested and what the result was.
- Template: "Our identifying assumption is [assumption]. We validate this
  with [test], finding [result of the test]."
- Length: 2–3 sentences.

**Paragraph 5 — Contribution to Literature (So What?)**
- Explicitly state 2–3 specific contributions.
- Each contribution should start with "We [verb]..." or "Unlike [X], we..."
- Reference 4–6 specific papers with citations.
- DO NOT write "This paper is the first to..." — use "We contribute to..."
- Length: 5–7 sentences.

**Paragraph 6 — Roadmap**
- "The remainder of the paper is organized as follows. Section 2 describes
  the data and institutional context. Section 3 presents the empirical
  strategy. Section 4 reports the main results. Section 5 concludes."
- Boring but mandatory. Keep to 3–4 sentences.

### Step 3 — Apply Writing Rules

From AGENTS.md:
- Hedging: "We find", "results suggest", "consistent with", "evidence indicates"
- NEVER: "proves", "definitively shows", "establishes causality beyond doubt"
- Contribution: "We add to...", "We contribute by...", "Unlike X, we..."
- NEVER: "This paper is the first to..."
- Economic terms stay in English even in the Vietnamese version

### Step 4 — Generate Output Files

Use the standard `.qmd` YAML header from AGENTS.md.

**`reports/draft_intro.qmd`** (English):
Complete Introduction with all 6 paragraphs, citations using [@key] syntax.

**`reports/draft_intro_v.qmd`** (Vietnamese):
Same structure in academic Vietnamese. Economic terms remain in English.

### Step 5 — Update _index.md
Change Skill 16 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

Present the full draft Introduction in Vietnamese, then:
```
📝 Bản nháp Introduction (6 đoạn) đã được viết.

Kiểm tra nhanh:
✅ Đoạn 1: Kết thúc bằng câu hỏi nghiên cứu rõ ràng?
✅ Đoạn 2: Headline number xuất hiện sớm?
✅ Đoạn 5: Trích dẫn ít nhất [N] bài cụ thể?

Bạn có muốn điều chỉnh đoạn nào không?
(Đặc biệt chú ý Đoạn 2 — headline number, và Đoạn 5 — contribution)
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 16 — Intro. Bước tiếp theo: **Skill 17 — Body** — lắp ráp toàn bộ thân bài."*

---

## Self-check
- [ ] Headline number confirmed by user before writing?
- [ ] Paragraph 1 ends with exactly one research question sentence?
- [ ] Paragraph 2 states the headline result in first 2 sentences?
- [ ] Paragraph 5 cites at least 4–6 specific papers by name?
- [ ] No "first to ever", "proves causality", "groundbreaking"?
- [ ] Roadmap paragraph matches actual paper section structure?
- [ ] Cả hai .qmd files đã lưu vào `reports/`?

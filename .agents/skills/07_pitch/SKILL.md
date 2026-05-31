---
name: pitch
skill_number: "07/20"
stage: POSITION (3/3)
description: >
  Skill 07/20 — POSITION Stage 3/3.
  Packages the priority research gap into a structured 12-item Pitch
  following the Robert Faff framework (adapted for economics).
  Output: position_3_pitch.md + _v.md.
  Call after Skill 06 (Gap Finder).
dependencies:
  - reports/position_2_gaps.md
next_skill: "08_varmap"
---

# Skill 07 — Pitch (Đóng gói ý tưởng)

> **Skill 07/20** | Stage: POSITION (3/3)
> ⏱ ~60 phút

---

## Nhiệm vụ duy nhất

**Đóng gói gap ưu tiên thành bản Pitch 12 điểm** — đủ rõ ràng để trình bày với advisor hoặc gửi cho đồng tác giả tiềm năng.

---

## Input bắt buộc

```
reports/position_2_gaps.md
reports/scout_2_id.md
reports/scout_3_papers.md
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Auto-Draft All 12 Items

Generate a complete draft using all context from Skills 01–06.

**The 12 Items (Economics-Adapted Faff Framework):**

| # | Item | Guidance |
|:--|:-----|:---------|
| 1 | Working Title | Treatment + Outcome + Context. ≤12 words. |
| 2 | Research Question | One precise causal question: "Does X causally affect Y for Z?" |
| 3 | Key Papers | 3 papers: role + how ours differs from each |
| 4 | Motivation | Theoretical + policy angle. Why should anyone care? |
| 5 | Identification Strategy | Strategy + specific source of variation + why it's credible HERE |
| 6 | Key Assumptions | 1–2 most critical assumptions + plausibility argument |
| 7 | Data | Source, type, coverage (N, years, geography), key variables |
| 8 | Contribution | "Compared to [X], we add [Y]" — explicit and specific |
| 9 | Policy Implications | Who should act, what should change? |
| 10 | Potential Concerns | Biggest threat + pre-planned defense |
| 11 | Target Journal | 1 primary + 1 backup + fit rationale |
| 12 | Bottom Line | 3 sentences: question → approach → takeaway |

### Step 2 — Apply Quality Gates Before Finalizing

**Gate 1 — Is Item 8 (Contribution) specific enough?**
```
❌ BAD: "This paper contributes to the minimum wage literature."
✅ GOOD: "Unlike Cengiz et al. (2019) who study formal US employment,
         we provide the first causal estimates of formal-to-informal
         transitions in a developing country with a large informal sector."
```
If Item 8 does not explicitly name at least one prior paper and state
what is being added, rewrite before presenting.

**Gate 2 — Is Item 5 (Identification) realistic?**
The strategy must match the data available in this context —
not a hypothetical ideal dataset.

**Gate 3 — Is Item 11 (Target Journal) realistic for an ECR?**
- AER/QJE/JPE: Only if contribution is genuinely breakthrough level.
- JDE, World Development, JEBO, JHR, Economic Modelling: Appropriate for most ECR first papers.
- If user suggests an unrealistic journal, flag it diplomatically.

**Items 5, 8, and 11 are USER DECISIONS.**
The agent presents options and drafts, but does NOT finalize these
three items without explicit user confirmation. These are the core
intellectual choices of the paper.

### Step 3 — Generate Output Files

**`reports/position_3_pitch.md`** (English):
```markdown
# Research Pitch: [Working Title]
Date: [YYYY-MM-DD]
Primary Journal: [Journal] | Backup: [Journal]

## 1. Working Title
[...]

## 2. Research Question
"Does [X] causally affect [Y] among [Z] in [context]?"

## 3. Key Papers
1. [Author (Year), Journal] — Their approach: [...] — How ours differs: [...]
2. [Author (Year), Journal] — Their approach: [...] — How ours differs: [...]
3. [Author (Year), Journal] — Their approach: [...] — How ours differs: [...]

## 4. Motivation
[Theoretical + policy motivation — 1 paragraph]

## 5. Identification Strategy ⭐ USER-CONFIRMED
[Strategy + source of variation + why credible in this specific context]

## 6. Key Assumptions
1. [Assumption] — Plausible because: [...]
2. [Assumption] — Plausible because: [...]

## 7. Data
- Source: [...]
- Type: [Panel / Cross-section / Time-series]
- Coverage: [N, years, geography]
- Key variables: [Y, X, Z/running var, main controls]

## 8. Contribution ⭐ USER-CONFIRMED
"Compared to [Paper 1] and [Paper 2], this paper adds [specific contribution]."

## 9. Policy Implications
[Specific: who should act, what should change, why this evidence matters]

## 10. Potential Concerns
[Biggest identification threat] — Pre-planned defense: [specific robustness check]

## 11. Target Journal ⭐ USER-CONFIRMED
Primary: [Journal] — Fit: [recent similar papers in this journal]
Backup: [Journal] — Fit: [...]

## 12. Bottom Line
[Sentence 1: Question.] [Sentence 2: Approach.] [Sentence 3: Expected contribution.]
```

**`reports/position_3_pitch_v.md`** (Vietnamese) — same structure, fully translated.

### Step 4 — Update _index.md
- Change Skill 07 from ⬜ → ✅.
- Fill in "Target Journal" field in Header.
- Key Decision: "Pitch finalized. Target: [journal]. ID: [strategy]. Contribution: [1 sentence]."
- Mark **POSITION Stage: COMPLETE**.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

Present all 12 items, then ask specifically about the 3 user-decision items:
```
📋 Bản Pitch 12 điểm (nháp):

[Hiển thị tóm tắt 12 items]

⭐ 3 điểm cần bạn xác nhận:

5. Identification Strategy:
   Tôi đề xuất: "[strategy + variation source]"
   → Bạn đồng ý không?

8. Contribution:
   Tôi đề xuất: "Compared to [X], we add [Y]"
   → Bạn có muốn điều chỉnh cách diễn đạt không?

11. Target Journal:
    Tôi đề xuất: [Journal] (backup: [Journal])
    → Bạn có muốn nhắm journal khác không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 07 — Pitch. 🎉 Giai đoạn POSITION hoàn thành!*
> *Bước tiếp theo: **Skill 08 — Var Map** — xác định chính xác từng biến số cần thiết."*

---

## Self-check
- [ ] Item 8 names specific prior papers and states explicit addition?
- [ ] Items 5, 8, 11 confirmed by user (not just AI-generated)?
- [ ] Item 11 journal realistic for ECR?
- [ ] Working title has treatment + outcome + context?
- [ ] Cả hai file output đã lưu vào `reports/`?
- [ ] `_index.md` Target Journal field filled?

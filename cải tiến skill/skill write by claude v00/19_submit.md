---
name: submit
skill_number: "19/20"
stage: FINALIZE (2/2)
description: >
  Skill 19/20 — FINALIZE Stage 2/2. THE FINAL SUBMISSION STEP.
  Assembles complete submission package: finalizes manuscript with
  correct JEL codes and abstract, writes cover letter, generates
  research highlights, runs pre-submission checklist.
  Output: final_manuscript.qmd + final_cover_letter.md + final_submission_check.md.
  Call after Skill 18 (Referee) with all Fatal issues patched.
dependencies:
  - reports/final_referee_shield.md (all 🔴 Fatal issues must be ⬜→✅)
  - reports/draft_intro.qmd
  - reports/draft_body.qmd
next_skill: "20_rr"
---

# Skill 19 — Submit (Gói Nộp Bài)

> **Skill 19/20** | Stage: FINALIZE (2/2)
> ⏱ ~60 phút
> ⚠️ **Sau bước này, bạn nộp bài.**

---

## Nhiệm vụ duy nhất

**Đóng gói đầy đủ hồ sơ nộp bài** theo đúng quy định của tạp chí mục tiêu. Không bỏ qua bước nào.

---

## Input bắt buộc

```
reports/final_referee_shield.md   ← Tất cả 🔴 phải đã xử lý
reports/draft_intro.qmd
reports/draft_body.qmd
_index.md                         ← Lấy Target Journal
```

Hỏi người dùng:
> *"Để hoàn thiện hồ sơ nộp bài, tôi cần:*
> *1. Tên đầy đủ của tất cả tác giả và đơn vị công tác?*
> *2. Tác giả liên lạc (corresponding author) là ai?*
> *3. Tất cả các vấn đề 🔴 trong Referee Shield đã được xử lý hết chưa?"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Verify All Fatal Issues Patched

Read `final_referee_shield.md`. Check that all 🔴 Fatal issues
have been moved to ✅ status.

If any 🔴 remains unresolved → STOP.
Alert user: "There are still [N] Fatal issues unresolved. These must
be addressed before submission."

### Step 2 — Finalize the Abstract

Write a 4-sentence abstract, maximum 150 words:
1. **Motivation sentence:** Why does this question matter?
2. **Method sentence:** What data and identification strategy?
3. **Finding sentence:** The headline number.
4. **Contribution sentence:** What does this add to the literature?

### Step 3 — Assign JEL Codes

Look up 2–4 codes at: https://www.aeaweb.org/jel/
DO NOT guess JEL codes from memory.
State: "Please verify these JEL codes at aeaweb.org/jel before submitting."

### Step 4 — Write Keywords

4–6 keywords, comma-separated. Choose terms that appear in the target
journal's scope statement and in titles of papers recently published there.

### Step 5 — Write the Cover Letter

3 short paragraphs:

**Paragraph 1 — The Pitch:**
"We submit '[Paper Title]' for consideration in [Journal Name].
The paper [1-sentence description of causal question and method]."

**Paragraph 2 — The Fit:**
"This paper fits [Journal]'s focus on [scope] because [1–2 sentences].
Our findings contribute to the ongoing debate on [topic], which has been
actively covered in your journal, including [cite 2 recent papers FROM
THIS SPECIFIC JOURNAL — not just the field]."

**Paragraph 3 — Logistics:**
"This paper has not been submitted elsewhere and is not under review.
Data and replication code will be made available upon acceptance.
All authors have approved this submission."

### Step 6 — Write Research Highlights

5 bullet points, maximum 85 characters each (some journals require these):
```
• [ID strategy] to identify the causal effect of [X] on [Y]
• [Headline result — quantified with number]
• Results robust to [specific checks]
• Effect concentrated among [heterogeneity group]
• Findings suggest [one-sentence policy implication]
```

### Step 7 — Pre-Submission Checklist

**`reports/final_submission_check.md`:**
```markdown
# Pre-Submission Checklist
Journal: [Name] | Date: [YYYY-MM-DD]

## A. Manuscript
- [ ] Abstract ≤ 150 words, follows 4-sentence structure
- [ ] JEL codes assigned and verified at aeaweb.org/jel
- [ ] 4–6 keywords listed
- [ ] Tables numbered sequentially (Table 1, 2, 3...)
- [ ] Figures numbered sequentially with captions
- [ ] All 🔴 Referee Shield issues resolved
- [ ] Standard errors clustered at correct level

## B. Journal Requirements
- [ ] Word count within journal limit (check Author Guidelines)
- [ ] Reference format matches journal style
- [ ] Blind review: no author names in manuscript body
- [ ] Appendix labeled (Appendix A, B...)

## C. Files
- [ ] final_manuscript.qmd (or rendered .pdf)
- [ ] final_cover_letter.md
- [ ] output/tables/ — all tables
- [ ] output/figures/ — all figures

## D. Submission Portal
- [ ] All authors added in submission system
- [ ] Corresponding author email is current
- [ ] Suggested reviewers list prepared (if journal requests)
```

### Step 8 — Generate Final Manuscript

**`reports/final_manuscript.qmd`** — Merge `draft_intro.qmd` and
`draft_body.qmd` into one complete document with:
- Updated abstract, JEL codes, keywords
- All Referee Shield patches applied
- Consistent formatting throughout

### Step 9 — Update _index.md
- Change Skill 19 from ⬜ → ✅.
- Mark **ENTIRE PIPELINE: COMPLETE**.
- Add final status:
```
🏁 Status: READY FOR SUBMISSION
🎯 Target: [Journal Name]
📅 Submission Date: [YYYY-MM-DD]
```

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📦 Hồ sơ nộp bài đã chuẩn bị xong:

📄 Abstract (≤150 từ): [Hiển thị bản nháp]
🏷️  JEL Codes: [X1, X2, X3] — ⚠️ Vui lòng xác nhận tại aeaweb.org/jel
🔑 Keywords: [k1, k2, k3, k4, k5]

📋 Checklist: [N]/[N] items hoàn thành

✅ Tất cả vấn đề 🔴 đã được xử lý
✅ Cover letter đã soạn
✅ Research highlights đã tạo

Bạn có muốn điều chỉnh Abstract hoặc Cover letter không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 19 — Submit Package. 🏁 TOÀN BỘ PIPELINE HOÀN THÀNH!*
> *Bạn đã đi từ ý tưởng thô đến bài báo sẵn sàng nộp qua 20 bước.*
> *Chúc bạn thành công. Nếu nhận được referee reports → Skill 20 — R&R sẽ giúp bạn xử lý."*

---

## Self-check
- [ ] All 🔴 Referee Shield issues confirmed resolved?
- [ ] Abstract exactly 4 sentences, ≤150 words?
- [ ] JEL codes looked up (not guessed)?
- [ ] Cover letter cites 2 recent papers FROM the target journal specifically?
- [ ] Checklist complete?
- [ ] `_index.md` marked PIPELINE COMPLETE?

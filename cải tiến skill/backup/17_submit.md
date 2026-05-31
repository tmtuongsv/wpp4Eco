---
name: submit
description: >
  Skill 17/17 — FINALIZE Stage 2/2. THE FINAL STEP.
  Assembles the complete submission package: finalizes the manuscript with
  correct JEL codes and abstract, writes the cover letter, generates research
  highlights, and runs the pre-submission checklist. Renames all files to
  journal-standard naming. Output: final_manuscript.qmd, final_cover_letter.md,
  final_submission_check.md. Call after completing skill 16_referee.
---

# 17_submit — Submit Package (Gói Nộp Bài)

> **Skill 17/17** | Stage: FINALIZE (2/2)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`
> ⚠️ **Bước cuối cùng của toàn pipeline. Sau bước này, bạn nộp bài.**

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Đóng gói đầy đủ hồ sơ nộp bài** theo đúng quy định của tạp chí mục tiêu: bản thảo hoàn chỉnh, cover letter, research highlights, và checklist kiểm tra lần cuối. Không bước nào được bỏ qua.

---

## Input bắt buộc

Đọc TẤT CẢ các file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/final_referee_shield.md
research/<tên-chủ-đề>/reports/draft_intro.qmd
research/<tên-chủ-đề>/reports/draft_body.qmd
research/<tên-chủ-đề>/_index.md
```

Hỏi người dùng (bằng tiếng Việt):
> *"Để chuẩn bị gói nộp bài hoàn chỉnh, tôi cần biết:*
> *1. Tạp chí mục tiêu chính xác là gì? (Ví dụ: Journal of Development Economics)*
> *2. Tên đầy đủ của tất cả các tác giả và đơn vị công tác?*
> *3. Tác giả liên lạc (corresponding author) là ai?"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Finalize the Manuscript

Make final passes on both draft files:

**Abstract (≤ 150 words, mandatory structure):**
1. Motivation sentence (Why does this matter?)
2. Method sentence (What data and strategy?)
3. Main finding sentence (The headline number)
4. Contribution sentence (What does this add?)

**JEL Codes:** Assign 2-4 codes from aeaweb.org/jel.
*(Must be looked up, not guessed. Common examples: C21, C23, J31, O15)*

**Keywords:** 4-6 keywords, comma-separated. Choose terms that appear in the journal's scope statement.

**Title:** Short (≤ 12 words), informative, no jargon. Should contain the topic AND method/context.

---

### Step 2 — Write the Cover Letter

A great cover letter is 3 short paragraphs:

**Paragraph 1 — The Pitch:**
*"We submit [Paper Title] for consideration in [Journal Name]. The paper addresses [research question] using [identification strategy] with [dataset]."*

**Paragraph 2 — The Fit:**
*"This paper fits [Journal Name]'s focus on [relevant scope] because... Our findings contribute to the debate on [topic], which has been actively covered in your journal by [cite 2 recent papers published in that journal]."*

**Paragraph 3 — The Logistics:**
*"This paper has not been submitted elsewhere. The data and code will be made available upon acceptance. We confirm that all authors have approved this submission."*

---

### Step 3 — Write Research Highlights

5 bullet points, maximum 85 characters each. These are often used for journal table-of-contents listings.

Format:
```
• We exploit [ID strategy] to identify the causal effect of [treatment] on [outcome].
• [Headline finding — quantified].
• Results are robust to [placebo / alternative sample / alternative measure].
• Effect is concentrated among [heterogeneity group].
• Findings suggest [policy implication in one sentence].
```

---

### Step 4 — Pre-Submission Checklist

Run a final gate check before the user clicks "Submit."

**`final_submission_check.md`**:
```markdown
# Pre-Submission Checklist: [Journal Name]
Date: [YYYY-MM-DD]

## A. Manuscript Quality
- [ ] Abstract ≤ 150 words and follows 4-sentence structure
- [ ] JEL codes assigned (2-4 codes)
- [ ] Keywords listed (4-6 terms)
- [ ] All Tables numbered sequentially (Table 1, 2, 3...)
- [ ] All Figures numbered sequentially and include captions
- [ ] All referee shield 🔴 issues have been patched
- [ ] Standard errors are clustered at the correct level

## B. Journal-Specific Requirements
- [ ] Word count is within journal limit (check journal's author guidelines)
- [ ] References format matches journal style (AEA: author-date)
- [ ] Appendix labeled correctly (Appendix A, B...)
- [ ] Blind review: No identifying information in manuscript body

## C. Supplementary Materials
- [ ] Cover letter addresses journal editor by name (if possible)
- [ ] Data availability statement included
- [ ] R code and data organized in a replication package (optional for submission, mandatory for final acceptance at most journals)

## D. File Package
- [ ] `final_manuscript.qmd` (or .pdf) — main paper
- [ ] `final_cover_letter.md`
- [ ] `final_submission_check.md` (this file)
- [ ] `output/tables/` — all tables
- [ ] `output/figures/` — all figures
```

---

### Step 5 — Generate Output Files

**`final_manuscript.qmd`** — The polished, complete manuscript with updated Abstract, JEL, Keywords, and all referee patches applied.

**`final_cover_letter.md`** (English) — The cover letter.

**`final_cover_letter_v.md`** (Vietnamese) — A Vietnamese translation for author's reference.

**`final_submission_check.md`** — The checklist above.

---

### Step 6 — Update `_index.md`

Change skill 17 from ⬜ → ✅.
Mark **ENTIRE PIPELINE: ✅ COMPLETE**.

Write the final status line:
```
🏁 Status: READY FOR SUBMISSION
🎯 Target: [Journal Name]
📅 Submission Date: [YYYY-MM-DD]
```

---

## Self-check (FINAL — before clicking Submit)

- [ ] Abstract đã viết đúng 4 câu (Motivation / Method / Finding / Contribution) không?
- [ ] JEL codes đã tra trực tiếp từ aeaweb.org chưa?
- [ ] Cover letter có đề cập 2 bài báo gần đây đã đăng trong tạp chí mục tiêu chưa?
- [ ] Tất cả các điểm 🔴 trong Referee Shield đã được giải quyết hết chưa?
- [ ] Toàn bộ file có tên bắt đầu bằng `final_` không?

---

## 🎉 Hoàn thành!

> ✅ Xong skill 17 — Submit Package.
> 🏁 **TOÀN BỘ PIPELINE ĐÃ HOÀN THÀNH!**
>
> *Bạn đã đi từ một ý tưởng thô đến một bài báo kinh tế hoàn chỉnh sẵn sàng nộp, trải qua 18 bước có kiểm soát.*
>
> *Chúc bạn thành công. Và nhớ rằng: Rejection không phải thất bại — đó là bước đầu tiên của hành trình Revise & Resubmit.* 💪

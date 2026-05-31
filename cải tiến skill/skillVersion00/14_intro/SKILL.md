---
name: intro
description: >
  Skill 14/17 — WRITER Stage 1/2.
  Writes the Introduction section of the economics paper following the
  standard structure of top journals (AER, QJE, JPE). Synthesizes all
  previous outputs (Gap, Pitch, Results) into a compelling opening that
  establishes motivation, contribution, and preview of findings.
  Output: draft_intro.qmd. Call after completing skill 13_robust.
---

# 14_intro — Introduction (Viết Mở Bài)

> **Skill 14/17** | Stage: WRITER (1/2)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Viết phần Introduction của bài báo.** Đây là phần khó nhất và quan trọng nhất — editor quyết định có gửi bài đi phản biện hay không chỉ dựa trên phần này. Mỗi câu phải có lý do tồn tại.

---

## Input bắt buộc

Đọc TẤT CẢ các file sau TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/position_2_gap.md
research/<tên-chủ-đề>/reports/position_3_pitch.md
research/<tên-chủ-đề>/reports/empirics_3_regress.qmd
research/<tên-chủ-đề>/reports/empirics_4_robust.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Trước khi viết, hãy cho tôi biết: Số liệu chính (headline number) của bạn là gì? Ví dụ: 'Tăng lương tối thiểu 10% làm giảm 3 điểm phần trăm tỷ lệ lao động phi chính thức.' Câu số liệu này sẽ là trái tim của cả bài báo."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Master the Introduction Blueprint

The standard Introduction structure in top economics journals (AER, QJE) follows a FIXED 6-paragraph recipe. Deviate from this at your peril.

**Paragraph 1 — The Hook (Why Does This Matter?)**
- Open with a striking fact, statistic, or policy question that establishes the economic importance of the topic.
- Must convince any educated reader (not just specialists) that this question is worth caring about.
- End with the research question, stated clearly in ONE sentence.

**Paragraph 2 — Preview of Findings (The Punchline)**
- State the headline result immediately. DO NOT bury it.
- *"We find that a 10% increase in the regional minimum wage reduces the probability of informal employment by 3 percentage points (p < 0.01)."*
- This is the "abstract within the abstract."

**Paragraph 3 — What We Do and How (Contribution to Methods)**
- Describe the data and identification strategy in 3-5 sentences. This is where you establish credibility.
- *"To identify the causal effect, we exploit the variation in regional minimum wages across Vietnam's four administrative regions and over time, using a Difference-in-Differences approach..."*

**Paragraph 4 — Why Should Anyone Believe You? (Validity)**
- Pre-empt the most obvious criticism. Briefly explain how you tested the key assumption (parallel trends, instrument validity, etc.).
- *"Our identifying assumption is that, absent the policy change, employment trends would have been parallel across regions. We validate this with an event study plot, finding no pre-trend..."*

**Paragraph 5 — So What? (Contribution to Literature)**
- Explicitly state 2-3 specific contributions to the academic literature.
- DO NOT say "This paper is the first to...". More credible formulations: "We add to...", "We contribute to...", "Our findings suggest..."
- Reference 4-6 specific recent papers this work relates to.

**Paragraph 6 — Roadmap**
- *"The rest of the paper is organized as follows. Section 2 describes the data. Section 3 outlines the empirical strategy..."*
- Boring, but mandatory. Keep it to 3-4 sentences.

---

### Step 2 — Apply the Language Rules

Strictly follow `SHARED_PRINCIPLES.md` §6:
- **NEVER write:** "This paper proves that..." → **Write:** "Results are consistent with..."
- **NEVER write:** "The policy definitely causes..." → **Write:** "We find evidence suggesting..."
- Economic terminology stays in English within the Vietnamese draft.

---

### Step 3 — Generate Output Files

**`draft_intro.qmd`** (English):
```markdown
---
title: "[Paper Title: Short, punchy, ≤12 words]"
subtitle: "Evidence from [Country/Context]"
date: today
format:
  html: default
  docx: default
---

## Introduction

[Paragraph 1: Hook — 3-4 sentences. Opening fact + research question]

[Paragraph 2: Findings preview — 2-3 sentences. Headline number]

[Paragraph 3: Methodology — 3-5 sentences. Data + ID strategy]

[Paragraph 4: Validity — 2-3 sentences. Main assumption test passed]

[Paragraph 5: Contribution — 5-7 sentences. 2-3 explicit contributions + literature linkages]

[Paragraph 6: Roadmap — 3-4 sentences. Section structure]
```

**`draft_intro_v.qmd`** (Vietnamese) — same structure, fully translated into Vietnamese. Academic economics Vietnamese style (not casual).

---

### Step 4 — Update `_index.md`

Change skill 14 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 15)

- [ ] Paragraph 1 có kết thúc bằng đúng một câu hỏi nghiên cứu rõ ràng không?
- [ ] Headline result (con số chính) có xuất hiện ở Paragraph 2 không (không được giấu xuống cuối)?
- [ ] Paragraph 5 có trích dẫn ít nhất 4-6 bài báo cụ thể từ file Papers (skill 02) không?
- [ ] Cả hai file output (`.qmd` EN và `.qmd` VI) đã có trong `reports/` chưa?
- [ ] Văn phong có tránh được các từ tuyệt đối như "proves", "definitely", "groundbreaking" không?

---

## Ví dụ mẫu

**Paragraph 2 — Good vs Bad:**

❌ **Bad:** *"In this paper, we explore whether minimum wages affect informality, and we find some interesting results that suggest there might be a relationship."*

✅ **Good:** *"We find that a 10% increase in the regional minimum wage reduces the probability of informal employment by 3.1 percentage points, or roughly 6% relative to the sample mean. This effect is concentrated among low-skilled workers in the manufacturing sector, and survives a battery of robustness checks including placebo treatments and alternative regional groupings."*

---

## Chuyển tiếp

> ✅ Xong skill 14 — Introduction.
> **Bước tiếp theo:** Gọi skill **15_body**
> *"Mở bài đã xong. Bây giờ chúng ta sẽ lắp ráp phần thân bài: Data, Empirical Strategy, Results, Conclusion."*

---
name: pitch
description: >
  Skill 05/17 — POSITION Stage 3/3.
  Packages the priority research idea into a structured 12-item Pitch
  following the Robert Faff framework (adapted for economics). Clarifies
  causal question, identification, data, contribution, and target journal.
  Output: position_3_pitch.md. Call after completing skill 04_gap.
---

# 05_pitch — Pitch (Đóng gói ý tưởng)

> **Skill 05/17** | Stage: POSITION (3/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Đóng gói Gap ưu tiên thành bản Pitch 12 điểm hoàn chỉnh** — đủ rõ ràng và thuyết phục để trình bày với giáo sư hướng dẫn hoặc gửi cho đồng tác giả tiềm năng.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/position_2_gaps.md
```

Xác nhận lại với người dùng (bằng tiếng Việt):
> *"Chúng ta sẽ xây dựng bản Pitch dựa trên Gap ưu tiên. Bạn có muốn điều chỉnh gì trước khi bắt đầu không?"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Draft the 12-Item Pitch

Auto-generate a full draft using all context collected from skills 00–04. Flag any item where context is insufficient and ask the user to fill in.

**The 12 Items (Economics-Adapted Faff Framework):**

| # | Item | Economics-Specific Guidance |
|:--|:-----|:---------------------------|
| 1 | Working Title | Should contain: treatment variable + outcome + context. E.g., "Minimum Wage and Informal Employment: Evidence from Vietnam" |
| 2 | Research Question | One precise causal question: "Does X causally affect Y for population Z?" |
| 3 | Key Papers | 3 most important papers (from skill 02/03): role, how ours differs |
| 4 | Motivation / Puzzle | Why does this question matter? Theoretical + policy angle |
| 5 | Identification Strategy | Which strategy + the intuition behind it (why it works HERE) |
| 6 | Key Assumptions | The 1–2 most critical assumptions + brief plausibility argument |
| 7 | Data | Source, type, coverage (N, years, geography), key variables |
| 8 | What's New? | "Compared to [Paper 1] and [Paper 2], this paper adds [X]" — be specific |
| 9 | So What? | Policy implications: who cares, what should they do differently? |
| 10 | Potential Concerns | Biggest threat to the identification + pre-planned defense |
| 11 | Target Journal | 1 primary + 1 backup journal, with brief fit rationale |
| 12 | Bottom Line | 3 sentences: question → approach → main takeaway |

---

### Step 2 — Present Draft and Collect Feedback

Present all 12 items in Vietnamese and ask:
> *"Đây là bản nháp Pitch. Bạn thấy phần nào cần điều chỉnh? (Đặc biệt chú ý items 5, 8, và 11)."*

Revise iteratively until user is satisfied.

---

### Step 3 — Apply Quality Gates

Before finalizing, verify:

**Q1 — Is contribution specific?**
- BAD: "This paper contributes to the literature on minimum wage."
- GOOD: "Unlike Cengiz et al. (2019) who focus on formal US employment, we provide the first causal estimates of formal-to-informal transitions in a developing country with a large informal sector."

**Q2 — Is identification realistic?**
- The strategy must match the data available, not a hypothetical ideal dataset.

**Q3 — Is target journal realistic for an ECR?**
- AER/QJE/JPE: Only if contribution is truly breakthrough.
- JDE, World Development, JEBO, Economic Modelling: Appropriate for most ECR first papers.

---

### Step 4 — Generate Output Files

**`position_3_pitch.md`** (English):
```markdown
# Research Pitch: [Working Title]
Date: [YYYY-MM-DD]
Target Journal: [Primary] | Backup: [Secondary]

## 1. Working Title
[...]

## 2. Research Question
[One precise causal question]

## 3. Key Papers
1. [Author (Year), Journal] — Role in our study: [...]
2. [Author (Year), Journal] — Role: [...]
3. [Author (Year), Journal] — Role: [...]

## 4. Motivation / Puzzle
[Theoretical + policy motivation — 1 short paragraph]

## 5. Identification Strategy
[Strategy + intuition + why credible in this specific context]

## 6. Key Assumptions
1. [Assumption] — Plausible because: [...]
2. [Assumption] — Plausible because: [...]

## 7. Data
- Source: [...]
- Type: [Panel / Cross-section / Time-series]
- Coverage: [N observations, years, geography]
- Key variables: [Treatment, Outcome, Main Controls, Instrument if IV]

## 8. What's New? (Contribution)
[Explicit comparison: "Compared to [X], we add [Y]"]

## 9. So What? (Policy Implications)
[Specific: who should act, what should change]

## 10. Potential Concerns
[Biggest threat] — Pre-planned defense: [...]

## 11. Target Journal
Primary: [Journal] — Fit: [recent similar papers + scope match]
Backup: [Journal] — Fit: [...]

## 12. Bottom Line (3 sentences)
[Question. Approach. Takeaway.]
```

**`position_3_pitch_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Update `_index.md`

Change skill 05 from ⬜ → ✅.
Update the "Target Journal" field in the `_index.md` header.
Mark **POSITION Stage: ✅ COMPLETE**.

---

## Self-check (Trước khi sang skill 06)

- [ ] Tiêu đề đã có treatment + outcome + context chưa?
- [ ] Item 8 ("What's New") có trả lời "Compared to what?" một cách cụ thể chưa?
- [ ] Item 11 (Target Journal) có thực tế với level của nghiên cứu này không?
- [ ] Advisor có thể đọc bản Pitch này và hiểu ngay contribution là gì không?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & employment — Vietnam

```
1. Working Title: Minimum Wage and the Formal-Informal Employment Nexus:
   Causal Evidence from Vietnam

2. Research Question: Does an increase in Vietnam's regional minimum wage
   causally shift workers from formal to informal employment?

5. Identification: Staggered DiD exploiting variation in the timing and
   magnitude of regional MW increases across Vietnam's provinces (2016–2022).
   Intuition: Provinces with larger MW increases relative to their wage
   distributions serve as treated units, compared to provinces with smaller
   increases, controlling for province and year fixed effects.

8. What's New?: Cengiz et al. (2019) cannot speak to informality due to
   CPS data limitations. Nguyen (2022) provides correlational evidence only.
   We provide the first CAUSAL estimates of MW-driven formal-to-informal
   transitions using VHLSS panel data with a credible DiD design.

11. Primary: Journal of Development Economics | Backup: World Development
```

---

## Chuyển tiếp

> ✅ Xong skill 05 — Pitch.
> 🎉 **Giai đoạn POSITION hoàn thành!**
> **Bước tiếp theo:** Gọi skill **06_varmap**
> *"Chiến lược đã rõ. Bây giờ chúng ta bước sang giai đoạn DATA — bắt đầu bằng việc xác định chính xác từng biến số cần thiết."*

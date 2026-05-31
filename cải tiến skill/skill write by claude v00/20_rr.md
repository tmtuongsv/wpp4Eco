---
name: revise-and-resubmit
skill_number: "20/20"
stage: REVISION
description: >
  Skill 20/20 — REVISION. NEW SKILL.
  Processes actual referee reports from the journal. Classifies each
  comment by referee and severity, drafts a point-by-point response
  letter, generates a prioritized revision action list, and tracks
  completion status. Works for both R&R and Reject & Resubmit cases.
  Output: revision_1_response.md + revision_2_action_list.md.
  Call when the user receives referee reports from the journal.
dependencies:
  - reports/final_submission_check.md
  - Actual referee reports (pasted by user)
next_skill: "none — pipeline complete after resubmission"
---

# Skill 20 — R&R (Revise & Resubmit)

> **Skill 20/20** | Stage: REVISION
> ⏱ ~120 phút
> 📖 Đọc trước: `AGENTS.md`

---

## Nhiệm vụ duy nhất

**Xử lý referee reports thật từ tạp chí** — phân loại từng comment, soạn response letter chuyên nghiệp, và lập danh sách hành động ưu tiên để revise bài báo.

---

## Input bắt buộc

```
reports/final_submission_check.md   ← Context về bài đã nộp
```

Hỏi người dùng:
> *"Bạn đã nhận được quyết định từ tạp chí. Hãy:*
> *1. Cho tôi biết quyết định là gì: R&R (Revise & Resubmit) hay Reject?*
> *2. Paste toàn bộ nội dung referee reports vào đây (bao gồm cả Editor's letter nếu có)."*

Nếu Reject (không phải R&R):
> *"Bài bị reject. Đây là chuyện bình thường — hầu hết bài báo đều bị reject lần đầu. Chúng ta có 2 lựa chọn:*
> *(a) Revise và nộp lại cho tạp chí thứ 2 (backup journal đã chọn ở Skill 07)*
> *(b) Revise sâu hơn và nộp lại tạp chí cũ nếu editor có tín hiệu khuyến khích.*
> *Dù theo hướng nào, Skill 20 vẫn giúp bạn xử lý các comments."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Parse and Classify Referee Comments

Read all referee reports carefully. For each comment:
- Assign an ID: [R1-C01], [R1-C02], [R2-C01], [AE-C01] (AE = Associate Editor)
- Classify severity:
  - 🔴 **Major:** Requires new analysis, new data, or fundamental reframing
  - 🟠 **Moderate:** Requires additional robustness checks, clarification, or new tables
  - 🟡 **Minor:** Wording, citations, typos, presentation

### Step 2 — Identify Patterns Across Referees

- Which concerns appear in multiple reports? → Highest priority.
- Which comments contradict each other? → Flag for strategic handling.
- What does the Editor's letter emphasize? → Editor's priorities outweigh referees.

### Step 3 — Draft the Response Letter Structure

A professional response letter has:

**Header:**
```
[Date]
Dear Professor [Editor Name],

We thank the Editor and the three referees for their careful reading of
our manuscript "[Title]" (Manuscript ID: [ID]) and their constructive
comments. We have substantially revised the paper in response to all
comments. Below, we provide point-by-point responses.

The referee comments are in [normal text]. Our responses are in [bold].
Changes to the manuscript are indicated in [blue/italics].
```

**For each comment, the response follows this structure:**
```
[R1-C01] [Original referee comment, quoted or closely paraphrased]

Response: [First acknowledge the concern genuinely — not defensively.
Then explain what you did. Then point to where in the manuscript.]

"We thank Referee 1 for this important point. [1–2 sentences
acknowledging the validity of the concern.] In response, we have
[specific action taken]. This analysis is now reported in [Section X /
Table Y / Appendix Z]. [Quote the new text if brief enough, or
summarize the new finding.]"
```

**Tone rules:**
- NEVER be defensive or dismissive
- Start every response by thanking the referee genuinely
- For comments you disagree with: "We respectfully maintain our
  original approach because [specific reason]." Then offer evidence.
- For major critiques: acknowledge the limitation honestly, explain
  what you did to address it, and state what remains as a limitation.

### Step 4 — Generate the Action List

Create a prioritized list of ALL changes needed in the manuscript.

Sort by:
1. New analyses required (highest effort — do these first)
2. New robustness checks
3. Rewriting sections
4. Adding/modifying tables and figures
5. Literature additions
6. Minor wording changes

### Step 5 — Generate Output Files

**`reports/revision_1_response.md`** (English):
```markdown
# Response to Reviewers: [Paper Title]
Journal: [Journal Name] | Manuscript ID: [ID]
Date: [YYYY-MM-DD]
Decision: [Major R&R / Minor R&R / Reject]

---

## Editor's Letter Summary
[Key points the editor emphasized]

## Referee 1 — [N] comments ([N] Major, [N] Moderate, [N] Minor)

### [R1-C01] — Severity: 🔴 Major
**Referee comment:**
> "[Quote or close paraphrase]"

**Response:**
[Draft response following the structure above]

**Manuscript change:** [Section X, lines Y–Z / New Table N]

### [R1-C02] — Severity: 🟡 Minor
[...]

## Referee 2 — [N] comments

[Same structure]

## Associate Editor — [N] comments

[Same structure]
```

**`reports/revision_2_action_list.md`** (English):
```markdown
# Revision Action List: [Paper Title]
Date: [YYYY-MM-DD]

## Priority 1 — New Analyses Required 🔴
| # | Comment | Action | Assigned to | Status |
|:--|:--------|:-------|:------------|:-------|
| 1 | [R1-C01] | [Specific action] | [Author] | ⬜ |

## Priority 2 — New Robustness Checks 🟠
[Same table structure]

## Priority 3 — Section Rewrites 🟠
[Same table structure]

## Priority 4 — Tables & Figures 🟡
[Same table structure]

## Priority 5 — Citations & Minor Edits 🟡
[Same table structure]

## Estimated Total Work
- New analyses: ~[N] hours
- Writing: ~[N] hours
- Total: ~[N] hours
```

**`reports/revision_1_response_v.md`** (Vietnamese) — same structure, fully translated.
**`reports/revision_2_action_list_v.md`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
- Change Skill 20 from ⬜ → ✅.
- Add entry to Key Decisions Log: "R&R received [date]. [N] major, [N] moderate, [N] minor comments."

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📬 Kết quả phân tích referee reports:

Quyết định: [R&R / Reject]
Tổng comments: [N] ([N] Major 🔴, [N] Moderate 🟠, [N] Minor 🟡)

📊 Phân bổ:
  Referee 1: [N] comments
  Referee 2: [N] comments
  [Referee 3: [N] comments]
  Editor: [N] comments

⚠️ Comments xuất hiện ở nhiều reviewers (ưu tiên cao nhất):
  1. [Chủ đề chung 1]
  2. [Chủ đề chung 2]

🎯 Ước tính công việc:
  - [N] phân tích mới cần chạy
  - [N] phần cần viết lại
  - Thời gian ước tính: ~[N] tuần

Tôi đã soạn nháp Response Letter cho toàn bộ [N] comments.
Bạn có muốn xem chi tiết comment nào trước không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 20 — R&R.*
> *Response letter và action list đã được tạo. Hãy bắt đầu với các Priority 1 tasks trước.*
> *Khi revision xong, pipeline bắt đầu lại từ Skill 18 (Referee Shield) để kiểm tra bản sửa trước khi resubmit."*

---

## Self-check
- [ ] All referee comments assigned an ID?
- [ ] Severity levels assigned for all comments?
- [ ] Patterns across referees identified?
- [ ] Editor's priorities identified separately from referees?
- [ ] Response letter draft follows acknowledge → action → location structure?
- [ ] Action list sorted by priority (new analyses first)?
- [ ] Estimated time included in action list?
- [ ] Cả bốn files đã lưu vào `reports/`?

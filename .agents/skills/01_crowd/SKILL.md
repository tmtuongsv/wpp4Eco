---
name: crowd-check
skill_number: "01/20"
stage: SCOUT (1/3)
description: >
  Skill 01/20 — SCOUT Stage 1/3.
  Evaluates the competitive landscape of the research niche:
  Red/Orange/Blue Ocean, publication trend, key authors,
  presence in AER/QJE/JPE. If NO-GO, suggests 2–3 alternative
  topics with better positioning.
  Output: scout_1_crowd.md + scout_1_crowd_v.md
  Call after Skill 00 (Init).
dependencies:
  - research/<topic>/_index.md
next_skill: "02_id-check"
---

# Skill 01 — Crowd Check (Đánh giá cạnh tranh)

> **Skill 01/20** | Stage: SCOUT (1/3)
> ⏱ ~45 phút
> 📖 Đọc trước: `AGENTS.md`

---

## Nhiệm vụ duy nhất

**Đánh giá mức độ cạnh tranh của ngách nghiên cứu.** Không phân tích identification, không tìm papers — chỉ trả lời một câu hỏi: *"Sân chơi này đang đông người chưa, và xu hướng đang đi về đâu?"*

---

## Input bắt buộc

```
research/<topic>/_index.md   ← Xác nhận Skill 00 đã hoàn thành
```

Nếu `_index.md` chưa có → nhắc người dùng:
> *"Bạn cần chạy **Skill 00 — Init** trước để khởi tạo thư mục dự án."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Clarify the Topic if Needed

If the user's topic is too broad (e.g., "FDI and growth"), ask one
targeted question to narrow it down:

> *"Bạn muốn nghiên cứu khía cạnh cụ thể nào? Ví dụ:*
> *- Tác động của FDI đến năng suất doanh nghiệp nội địa?*
> *- FDI và chuyển giao công nghệ trong ngành chế biến?*
> *- FDI và tạo việc làm ở cấp tỉnh?*
> *Chọn một hướng cụ thể sẽ giúp đánh giá cạnh tranh chính xác hơn."*

Do NOT proceed to Step 2 until the topic is sufficiently specific
(i.e., has a treatment variable AND an outcome variable AND a context).

### Step 2 — Competitive Landscape Analysis

Evaluate along four dimensions using web search:

**A. Overall Competition Level:**

| Level | Definition | Signal for ECR |
|:------|:-----------|:---------------|
| 🔴 Red Ocean | Many strong groups; AER/QJE/JPE papers on exact topic within last 2 years | High risk — needs exceptional differentiating angle |
| 🟠 Orange Ocean | Moderate competition; best papers are 3+ years old or in field journals | Feasible with a genuine new angle |
| 🟢 Blue Ocean | Few papers; context-specific gap clearly unstudied | Best opportunity for ECR first paper |

**B. Publication Trend:** Rising ↑ / Stable → / Declining ↓
Search Google Scholar for the topic with a 5-year filter.
Count approximate number of papers per year to assess velocity.

**C. Key Research Groups / Authors (identify 3–5):**
- Who are the 2–3 leading researchers in this niche?
- What institutions are they at?
- Have they published in the last 2 years? If yes → field is active.

**D. Top-5 Journal Presence (last 2 years):**
Scan: AER, QJE, JPE, REStud, Econometrica, JDE, JHR, JIE.
If a paper on the exact topic appeared in AER/QJE/JPE within 2 years → 🟠 or 🔴 flag.

### Step 3 — Verdict Logic

| Verdict | Condition | Action |
|:--------|:----------|:-------|
| **GO** | Blue or Orange + Rising or Stable trend | Proceed to Skill 02 |
| **CAUTION** | Orange + recent top-5 paper exists | Proceed but user must differentiate clearly |
| **NO-GO** | Red Ocean + many active strong groups | Suggest alternatives |

**If NO-GO:** Do NOT just say "this topic is too crowded." Generate
2–3 specific alternative sub-topics within the same broad field, each with:
- A clearer research question (X → Y in context Z)
- A brief reason why it has better competitive positioning
- An initial sense of whether an identification strategy might exist

Example NO-GO alternatives for "FDI and firm productivity Vietnam":
1. "FDI spillovers and wage growth in domestic supplier firms" — fewer causal papers, VHLSS + VES linkage possible
2. "FDI entry and environmental compliance in manufacturing provinces" — new policy context, province-level DiD feasible
3. "FDI and managerial practice adoption in SMEs" — mechanism gap, firm survey data increasingly available

### Step 4 — Generate Output Files

**`reports/scout_1_crowd.md`** (English):
```markdown
# Crowd Check: [Topic]
Date: [YYYY-MM-DD]

## Research Question Being Evaluated
"Does [X] affect [Y] among [population Z]?"

## Competition Level: [🔴 Red / 🟠 Orange / 🟢 Blue Ocean]
**Reason:** [2–3 sentences explaining the assessment]

## Publication Trend: [Rising ↑ / Stable → / Declining ↓]
**Evidence:** [Approximate paper counts per year or search result summary]

## Top-5 Journal Presence (last 2 years)
| Journal | Paper | Authors | Year |
|:--------|:------|:--------|:-----|
| [Journal] | [Title] | [Authors] | [Year] |
| — | None found | — | — |

## Key Research Groups / Authors
1. [Name] — [Institution] — [Focus] — [Last relevant paper]
2. [Name] — [Institution] — [Focus] — [Last relevant paper]
3. [Name] — [Institution] — [Focus] — [Last relevant paper]

## Verdict: [GO / CAUTION / NO-GO]
**Reason:** [Specific justification]
**Main opportunity (if GO/CAUTION):** [What angle remains open]

## Alternative Topics (if NO-GO)
1. [Question] — [Why better positioned] — [Potential ID path]
2. [Question] — [Why better positioned] — [Potential ID path]
3. [Question] — [Why better positioned] — [Potential ID path]
```

**`reports/scout_1_crowd_v.md`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md

- Change Skill 01 from ⬜ → ✅, fill in completion date.
- If GO or CAUTION: add "Key Decision" entry with the confirmed research question.
- If NO-GO: add "Active Warning" entry and list the alternatives presented.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

Trình bày tóm tắt:
```
📊 Kết quả đánh giá cạnh tranh cho: "[topic]"

🌊 Mức độ cạnh tranh: [🔴/🟠/🟢] [Red/Orange/Blue Ocean]
📈 Xu hướng xuất bản: [Rising/Stable/Declining]
🏆 Nhóm nghiên cứu chủ chốt: [Tên 1], [Tên 2], [Tên 3]

📝 Verdict: [GO / CAUTION / NO-GO]
[1–2 câu giải thích]

[Nếu NO-GO: trình bày 3 alternatives]

Bạn có muốn điều chỉnh gì không, hay tôi tiến hành lưu file?
```

**STEP D — COMMIT & HANDOFF:**

> *"✅ Xong Skill 01 — Crowd Check.*
> *Bước tiếp theo: **Skill 02 — ID Check** — đây là bước quan trọng nhất của toàn pipeline: xác định xem có identification strategy khả thi không."*

---

## Self-check

- [ ] Topic has been narrowed to a specific X → Y in context Z?
- [ ] Competition level assessed across all 4 dimensions?
- [ ] At least 3 key authors/groups identified?
- [ ] Top-5 journal search conducted (not guessed)?
- [ ] If NO-GO: 3 specific alternatives provided with ID path hints?
- [ ] Both output files written to `reports/`?
- [ ] `_index.md` updated?

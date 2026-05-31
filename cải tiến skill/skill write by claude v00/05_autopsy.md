---
name: autopsy
skill_number: "05/20"
stage: POSITION (1/3)
description: >
  Skill 05/20 — POSITION Stage 1/3.
  Deep-reads 3 Key Papers: dissects identification strategy, data coverage,
  core assumptions, and extracts author-stated limitations and future
  research directions. Output: position_1_autopsy.md + _v.md.
  Call after Skill 04 (Literature Map).
dependencies:
  - reports/lit_1_map.md
  - reports/scout_3_papers.md
next_skill: "06_gap"
---

# Skill 05 — Autopsy (Giải phẫu bài báo)

> **Skill 05/20** | Stage: POSITION (1/3)
> ⏱ ~90 phút
> 📖 Đọc trước: `AGENTS.md`

---

## Nhiệm vụ duy nhất

**Đọc và phân tích cực sâu 3 bài báo quan trọng nhất** — bóc tách từng lớp identification strategy và trích xuất chính xác những hạn chế mà tác giả tự thừa nhận.

---

## Input bắt buộc

```
reports/scout_3_papers.md
reports/lit_1_map.md
```

Hỏi người dùng:
> *"Từ danh sách Key Papers, bạn muốn chọn 3 bài nào để đọc sâu? Gợi ý: chọn 1 bài seminal, 1 bài methodology, và 1 bài closest competitor của mình."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Source the Paper Content

If PDF files exist in `pdf/`, read them.
If no PDF: ask user to paste the Abstract, Methodology section, and
Conclusion/Limitations section for each paper before proceeding.

Do NOT perform the autopsy based on the paper's abstract alone —
the Limitations section in the Conclusion is the critical input.

### Step 2 — Dissect Each Paper

For each of the 3 papers, extract systematically:

**1. Research Question & Estimand**
- Precise causal question
- Estimand: ATE / ATT / LATE

**2. Identification Strategy**
- Exact method (DiD / IV / RDD / ...)
- Identifying variation: what changes, for whom, when
- What the counterfactual looks like

**3. Key Assumptions**
- State each critical assumption
- Was it tested? How? Result?
- Example: "Parallel trends — tested via event study (Fig 2). Generally holds but noisy for manufacturing sub-sector."

**4. Data and Sample**
- Source, coverage (years, geography, N), unit of observation
- Key data limitations

**5. Main Finding**
- Central coefficient with economic magnitude, not just direction
- Example: "A 10% MW increase reduces employment by 0.5%, equivalent to ~15,000 jobs."

**6. Declared Limitations / Future Research — MOST CRITICAL**
- Quote or closely paraphrase the exact limitations the authors acknowledge
- These are the "gift-wrapped gaps" for the next researcher
- Look specifically in: final paragraphs of Introduction, Conclusion section, footnotes

### Step 3 — Cross-Paper Synthesis

After dissecting all 3 papers:
- What do they all share? (Common data gaps, common untested assumptions, common blind spots)
- Where do they contradict each other, and why?
- What dimensions are completely absent across all three?

### Step 4 — Generate Output Files

**`reports/position_1_autopsy.md`** (English):
```markdown
# Paper Autopsy: [Topic]
Date: [YYYY-MM-DD]

## Paper 1: [Short cite, e.g., Cengiz et al. (2019 QJE)]
- **Full Title:** [...]
- **Research Question / Estimand:** [...]
- **Identification:** [Strategy] — Identifying variation: [exact source]
- **Key Assumptions:** [Assumption] — Tested? [Yes/No/Partially — how]
- **Data & Sample:** [Source, N, Years] — Key limitation: [...]
- **Main Finding:** [Coefficient + economic magnitude in plain language]
- **Authors' Declared Limitations/Future Work:**
  > "[Direct quote or close paraphrase from their Conclusion section]"

## Paper 2: [...]
[Repeat structure]

## Paper 3: [...]
[Repeat structure]

## Cross-Paper Synthesis
- **Common challenges across all 3:** [...]
- **Contradictions:** [Paper A finds X; Paper B finds Y — possible reason: ...]
- **Dimensions unexplored by all three:** [...]
```

**`reports/position_1_autopsy_v.md`** (Vietnamese) — same structure, fully translated.

### Step 5 — Update _index.md
Change Skill 05 from ⬜ → ✅.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
Trình bày tóm tắt kết quả giải phẫu từng bài và phần Cross-Paper Synthesis. Hỏi:
> *"Tôi đã hoàn thành giải phẫu 3 bài. Phần quan trọng nhất là đây: [trình bày Declared Limitations của từng bài]. Bạn thấy có điểm nào cần làm rõ thêm không?"*

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 05 — Autopsy. Bước tiếp theo: **Skill 06 — Gap Finder**."*

---

## Self-check
- [ ] Đã đọc nội dung thực của paper (không chỉ abstract)?
- [ ] Identifying variation được mô tả cụ thể (không phải chỉ "dùng DiD")?
- [ ] Limitations trích từ Conclusion thực sự, không phải tự suy đoán?
- [ ] Cross-Paper Synthesis có ít nhất 1 khoảng trống chung?
- [ ] Cả hai file output đã lưu vào `reports/`?

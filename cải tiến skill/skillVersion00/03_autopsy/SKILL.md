---
name: autopsy
description: >
  Skill 03/17 — POSITION Stage 1/3.
  Deep-reads 3 Key Papers: dissects identification strategy, data coverage,
  core assumptions, and explicitly extracts author-stated limitations and
  future research directions. Output: position_1_autopsy.md.
  Call after completing skill 02_papers.
---

# 03_autopsy — Autopsy (Giải phẫu bài báo)

> **Skill 03/17** | Stage: POSITION (1/3)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Đọc và phân tích cực sâu 3 bài báo quan trọng nhất** — bóc tách từng lớp identification strategy và trích xuất chính xác những hạn chế mà tác giả tự thừa nhận.

---

## Input bắt buộc

Đọc file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/scout_3_papers.md
```

Hỏi người dùng (bằng tiếng Việt):
> *"Từ danh sách Key Papers, bạn muốn chọn 3 bài nào để đọc sâu? Gợi ý: chọn 1 bài seminal và 2 bài closest competitors của mình."*

Nếu có PDF trong `research/<tên-chủ-đề>/pdf/`, đọc nội dung để phân tích. Nếu không có công cụ đọc PDF, yêu cầu người dùng paste phần abstract, methodology, và conclusion/limitations.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Dissect Paper 1 (and repeat for 2 & 3)

For each paper, extract systematically:

**1. Research Question**
- What precise causal question is this paper trying to answer?
- What is the estimand? (ATE / ATT / LATE)

**2. Identification Strategy**
- What is the exact method used? (DiD / IV / RDD / Matching...)
- What is the identifying variation? (What changes and for whom?)
- What does the counterfactual look like?

**3. Key Assumptions**
- What are the critical assumptions for the identification to hold?
- Were they tested? How? What were the results?
- Example: "Parallel trends — tested via event study (Fig 2), generally holds but noisy for manufacturing sub-sector."

**4. Data and Sample**
- Source, coverage (years, geography, N), unit of observation.
- Key data limitations (missing variables, sample restrictions, measurement issues).

**5. Main Finding**
- State the central coefficient with economic magnitude, not just direction.
- Example: "A 10% MW increase reduces employment by 0.5%, equivalent to ~15,000 jobs."

**6. Declared Limitations / Future Research (MOST IMPORTANT)**
- Quote or paraphrase the exact limitations the authors acknowledge.
- These are the "gift-wrapped gaps" for the next researcher.
- Example: "Authors note their design cannot speak to informal sector adjustments, especially relevant in developing countries."

---

### Step 2 — Cross-Paper Synthesis

After dissecting all 3 papers:
- What do they all share? (Common data gaps, common untested assumptions, common geographic blind spots)
- What do they contradict each other on, and why might that be?
- What dimensions are completely absent across all three?

---

### Step 3 — Generate Output Files

**`position_1_autopsy.md`** (English):
```markdown
# Paper Autopsy: [Topic]
Date: [YYYY-MM-DD]

## Paper 1: [Short cite, e.g., Cengiz et al. (2019)]
- **Full Title:** [...]
- **Research Question / Estimand:** [...]
- **Identification:** [Strategy] — Identifying variation: [...]
- **Key Assumptions:** [Assumption] — Tested? [Yes/No — How]
- **Data & Sample:** [Source, N, Years] — Limitations: [...]
- **Main Finding:** [Coefficient + economic magnitude]
- **Authors' Declared Limitations/Future Work:**
  > "[Direct quote or close paraphrase from Conclusion section]"

## Paper 2: [...]
[Repeat structure]

## Paper 3: [...]
[Repeat structure]

## Cross-Paper Synthesis
- **Common challenges:** [...]
- **Contradictions:** [Paper A says X; Paper B says Y — possible reason: ...]
- **Unexplored dimensions:** [...]
```

**`position_1_autopsy_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 4 — Update `_index.md`

Change skill 03 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 04)

- [ ] Đã giải phẫu đủ 3 bài chưa?
- [ ] Phần Identification có ghi rõ "identifying variation" là gì không?
- [ ] Phần Limitations có phải hạn chế ảnh hưởng đến causal claim không (chứ không chỉ là "cần thêm data")?
- [ ] Phần Cross-Paper Synthesis có phát hiện được ít nhất 1 khoảng trống chung không?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & employment

```
## Paper 1: Cengiz et al. (2019 QJE)
- Research Question: Does minimum wage reduce employment for low-wage workers in the US?
- Estimand: Average effect on employment counts in low-wage wage bins.
- Identification: Staggered DiD + Bunching Estimator.
  Identifying variation: Timing and size of state-level MW changes (138 events).
- Key Assumptions: Parallel trends in employment across wage bins.
  Tested: Event study (Figure III) — holds for pre-period.
- Data: CPS (1979–2016). Limitation: Aggregate state-level — cannot identify
  formal vs. informal employment transitions.
- Main Finding: No significant employment loss. Missing jobs below new MW
  offset by excess jobs just above it.
- Authors' Declared Limitations:
  > "Our analysis is necessarily silent on whether MW affects worker
    quality, hours, or compliance rates, particularly in contexts with
    large informal sectors."
```

---

## Chuyển tiếp

> ✅ Xong skill 03 — Autopsy.
> **Bước tiếp theo:** Gọi skill **04_gap**
> *"Dựa trên kết quả giải phẫu, chúng ta sẽ xác định và xếp hạng các lỗ hổng để chọn hướng đi tốt nhất."*

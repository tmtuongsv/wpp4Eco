---
name: referee
description: >
  Skill 16/17 — FINALIZE Stage 1/2.
  Simulates a rigorous peer review by adopting three distinct referee
  perspectives: an Econometrician (attacks identification), a Field Expert
  (attacks contribution), and an Editor (attacks clarity and fit).
  Generates a Defense Strategy Table and patches the draft.
  Output: final_referee_shield.md. Call after completing skill 15_body.
---

# 16_referee — Referee Shield (Giả lập Phản biện)

> **Skill 16/17** | Stage: FINALIZE (1/2)
> ⏱ ~90 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**AI đóng vai 3 phản biện khác nhau để tấn công bài báo từ mọi góc độ trước khi tác giả nộp**, sau đó tổng hợp thành một bảng chiến lược phòng thủ (Defense Strategy Table) và đề xuất các đoạn vá cụ thể vào bản thảo.

---

## Input bắt buộc

Đọc TẤT CẢ các file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/draft_intro.qmd
research/<tên-chủ-đề>/reports/draft_body.qmd
research/<tên-chủ-đề>/reports/empirics_4_robust.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Tôi sắp đội 3 chiếc mũ khác nhau và tấn công bài báo của bạn thật sự như một phản biện tạp chí. Bạn muốn tôi nhắm vào tạp chí nào? (Ví dụ: Journal of Development Economics, World Development, Economic Development and Cultural Change...) Mức độ kỳ vọng của tạp chí sẽ quyết định mức độ khắt khe của tôi."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Referee #1: The Econometrician (Methodologist)
**Role:** This reviewer is a specialist in causal inference and econometrics. They don't care about the topic — they only care about whether the identification is clean.

**Attack angles:**
- Is the identification assumption (Parallel Trends, Exclusion Restriction, Continuity) credibly satisfied?
- Are there any pre-trends in the event study?
- Is the clustering level appropriate?
- Could the main result be driven by a confounding policy (e.g., another policy happened at the same time)?
- If DiD: Staggered adoption? If yes, is there heterogeneous treatment effect bias?

**Format of output:** 3-5 specific objections, each as:
```
[R1-OBJ-01] "The author assumes parallel trends, but Figure 1 shows a slight upward drift in the pre-period for treated provinces. This is potentially problematic."
→ Defense: [Exact suggestion for what to add/change in the paper]
```

---

### Step 2 — Referee #2: The Field Expert (Substance)
**Role:** This reviewer is the leading scholar in the topic area. They know every paper and will catch any overclaim or missed literature.

**Attack angles:**
- Is the literature review complete? What recent papers were missed?
- Is the contribution overstated?
- Is the economic mechanism explained convincingly?
- Does the data match what the theory predicts?
- Are the policy recommendations grounded in the actual magnitude of the findings?

**Format:** Same 3-5 objections + defense format.

---

### Step 3 — Referee #3: The Editor (Clarity & Fit)
**Role:** The managing editor assesses fit, clarity, and "is this interesting to our readers?"

**Attack angles:**
- Does the Introduction hook the reader in the first paragraph?
- Is the headline finding clear and stated early enough?
- Is the paper too long? (Most top journals want under 40 pages).
- Does this paper fit the journal's scope? (Development econ paper shouldn't go to finance journal).
- Is the English/writing professional enough?

**Format:** Same 3-5 objections + defense format.

---

### Step 4 — Synthesize the Defense Strategy Table

Create a master table summarizing ALL objections and responses.

**`final_referee_shield.md`** (English):
```markdown
# Referee Shield: [Topic]
Date: [YYYY-MM-DD]
Target Journal: [Journal Name]

## Defense Strategy Table

| # | Referee | Objection | Severity | Defense Action | Status |
|:--|:--------|:----------|:---------|:---------------|:-------|
| R1-01 | Econometrician | [Objection] | 🔴 Fatal / 🟠 Major / 🟡 Minor | [Specific action: add X analysis, rewrite Y paragraph] | ⬜ To Do |
| R1-02 | Econometrician | [...] | [...] | [...] | ⬜ |
| R2-01 | Field Expert | [...] | [...] | [...] | ⬜ |
| R3-01 | Editor | [...] | [...] | [...] | ⬜ |

## Priority Actions (Sort Fatal → Minor)
1. 🔴 [Fatal issue 1] — Must fix before submission.
2. 🔴 [Fatal issue 2] — Must fix.
3. 🟠 [Major issue 1] — Should fix.
4. 🟡 [Minor issue] — Nice to fix.
```

**`final_referee_shield_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 5 — Patch the Draft

For each 🔴 (Fatal) issue, AI must proactively generate the specific paragraph/table/analysis needed to fix it, and instruct the user where exactly to insert it in `draft_body.qmd`.

---

### Step 6 — Update `_index.md`

Change skill 16 from ⬜ → ✅.

---

## Self-check (Trước khi sang skill 17)

- [ ] Có đủ 3 giọng phản biện khác nhau (Phương pháp / Chuyên môn / Biên tập) không?
- [ ] Bảng chiến lược phòng thủ có phân loại Severity (🔴/🟠/🟡) không?
- [ ] Các vấn đề 🔴 đã có đề xuất vá cụ thể chưa (không chỉ "cần nghiên cứu thêm")?
- [ ] Cả hai file (EN và VI) đã có trong `reports/` chưa?

---

## Chuyển tiếp

> ✅ Xong skill 16 — Referee Shield.
> **Bước tiếp theo:** Gọi skill **17_submit**
> *"Tất cả các lỗ hổng nghiêm trọng đã được vá. Bây giờ là bước cuối cùng: đóng gói hồ sơ nộp bài hoàn chỉnh."*

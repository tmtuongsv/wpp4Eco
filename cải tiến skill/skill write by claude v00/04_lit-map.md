---
name: literature-map
skill_number: "04/20"
stage: LITERATURE (1/1)
description: >
  Skill 04/20 — LITERATURE Stage 1/1. NEW SKILL.
  Expands the 5–7 Key Papers into a structured citation map of 20–30
  papers organized into 3–4 thematic clusters. This map serves as the
  direct input for writing the Related Literature section later.
  Output: lit_1_map.md + lit_1_map_v.md.
  Call after Skill 03 (Key Papers).
dependencies:
  - reports/scout_3_papers.md
next_skill: "05_autopsy"
---

# Skill 04 — Literature Map (Bản đồ tài liệu)

> **Skill 04/20** | Stage: LITERATURE
> ⏱ ~60 phút
> 📖 Đọc trước: `AGENTS.md`

---

## Nhiệm vụ duy nhất

**Xây dựng bản đồ tài liệu 20–30 bài** được tổ chức thành 3–4 nhóm chủ đề (clusters). Đây là xương sống của phần Related Literature sau này — không phải đọc sâu, mà là lập bản đồ.

---

## Input bắt buộc

```
reports/scout_3_papers.md
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define Thematic Clusters

Based on the Key Papers and the research question, identify 3–4 thematic
clusters that the paper's Related Literature section will need to address.

**General cluster structure for an empirical economics paper:**

**Cluster A — Theoretical Foundation**
Papers that establish the theoretical mechanism linking X to Y.
(Usually 4–6 papers — classic theory, models, frameworks.)

**Cluster B — Empirical Evidence on X → Y (General)**
Papers estimating the effect of X on Y in other contexts (typically developed countries).
(Usually 6–8 papers — the "international evidence" strand.)

**Cluster C — Evidence in Similar Contexts**
Papers studying X → Y in developing countries, or the same country on different outcomes.
(Usually 5–7 papers — the "our context is different" justification.)

**Cluster D — The Specific Mechanism / Outcome Strand**
Papers focused on Y specifically, or on the mechanism channel the paper will test.
(Usually 4–6 papers — the "prior literature on Y" strand.)

The user's paper will position itself at the intersection of clusters B, C,
and D — citing prior work while arguing that no paper has yet addressed
the specific X → Y in the user's context with credible identification.

### Step 2 — Populate Each Cluster

For each cluster, identify 5–8 papers beyond the Key Papers list.
Use Google Scholar: search combinations of cluster keywords, filter by
citations (higher = more canonical) and year (prefer last 10 years unless
foundational).

**For each paper in a cluster, record:**
- Short citation (Author, Year)
- One-sentence description of its relevance to this cluster
- Whether it is cited by the Key Papers (increases credibility of including it)
- Open access? (Yes/No/Unknown)

### Step 3 — Mandatory Spot-Check Verification

This step has 20–30 papers. Hallucination risk is higher at scale.
Apply spot-check verification to ALL papers:
1. Search Google Scholar for exact title.
2. Confirm author, journal, and year match.
3. If unverifiable → remove and note "removed: could not verify."

### Step 4 — Map Positioning Statement

Write a 3–4 sentence "positioning statement" that explains where the
user's paper sits relative to the four clusters. This will become the
core paragraph of the Related Literature section.

Example:
"A large literature studies the effect of minimum wages on formal employment
(Cluster B). A smaller but growing strand examines labor market effects in
developing countries (Cluster C). However, this literature has largely
focused on formal sector outcomes due to data constraints (Cluster D gap).
This paper contributes by providing the first causal estimates of
minimum wage effects on the formal-informal margin in Vietnam, a context
with one of the largest informal sectors in Southeast Asia."

### Step 5 — Generate Output Files

**`reports/lit_1_map.md`** (English):
```markdown
# Literature Map: [Topic]
Date: [YYYY-MM-DD]
Total papers mapped: [N] | Verified: [N] | Removed (unverifiable): [N]

## Research Question
"Does [X] causally affect [Y] among [Z] in [context]?"

## Cluster A — [Cluster Name: Theoretical Foundation]
**Purpose in paper:** Establish the theoretical mechanism

| # | Citation | Relevance | OA? |
|:--|:---------|:----------|:----|
| 1 | Author (Year) | [1 sentence] | Yes/No |
| 2 | Author (Year) | [1 sentence] | Yes/No |
...

## Cluster B — [Cluster Name: General Empirical Evidence]
**Purpose in paper:** Establish what is known in other contexts
[Same table structure]

## Cluster C — [Cluster Name: Similar Context Evidence]
**Purpose in paper:** Show relevance to developing country / this country
[Same table structure]

## Cluster D — [Cluster Name: Outcome / Mechanism Strand]
**Purpose in paper:** Situate the specific outcome or channel being studied
[Same table structure]

## Positioning Statement
[3–4 sentences explaining where this paper fits in the map]

## Notes for Literature Section Writing (Skill 16)
- Cluster A: Cite to motivate theory, not belabor it. 2–3 citations max in text.
- Cluster B: This is where closest competitors live. Engage critically.
- Cluster C: Use to argue why context matters.
- Cluster D: Use to motivate the specific outcome measure.
```

**`reports/lit_1_map_v.md`** (Vietnamese) — same structure, fully translated.

Also append all new verified entries to `references.bib`.

### Step 6 — Update _index.md

- Change Skill 04 from ⬜ → ✅.
- Key Decision: "Literature map complete. [N] papers across [N] clusters. Positioning: [1-sentence summary]."

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

```
🗺️ Bản đồ tài liệu cho: "[topic]"

Tôi đã tổ chức [N] bài báo thành [N] nhóm chủ đề:

📌 Cluster A — [Tên]: [N] bài (Nền lý thuyết)
📌 Cluster B — [Tên]: [N] bài (Bằng chứng quốc tế)
📌 Cluster C — [Tên]: [N] bài (Bằng chứng bối cảnh tương tự)
📌 Cluster D — [Tên]: [N] bài (Strand về outcome/mechanism)

🎯 Định vị nghiên cứu của bạn:
"[Positioning statement 2–3 câu tiếng Việt]"

Bài báo của bạn lấp đầy khoảng trống ở giao điểm của [B, C, D].

⚠️ Đã xác minh [N]/[N] bài. Loại bỏ [N] bài không xác minh được.

Bạn có muốn điều chỉnh cluster nào không, hay tôi tiến hành lưu file?
```

**STEP D — COMMIT & HANDOFF:**

> *"✅ Xong Skill 04 — Literature Map.*
> *Bước tiếp theo: **Skill 05 — Autopsy** — đọc thật sâu 3 bài quan trọng nhất để tìm ra chính xác những hạn chế mà tác giả tự thừa nhận."*

---

## Self-check

- [ ] 3–4 thematic clusters defined with clear purposes?
- [ ] 20–30 papers total across all clusters?
- [ ] ALL papers spot-checked for existence (not just Key Papers)?
- [ ] Positioning statement written (3–4 sentences)?
- [ ] Removed papers explicitly noted in output?
- [ ] `references.bib` updated with new entries?
- [ ] Both output files written to `reports/`?

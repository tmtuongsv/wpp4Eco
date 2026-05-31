---
name: key-papers
skill_number: "03/20"
stage: SCOUT (3/3)
description: >
  Skill 03/20 — SCOUT Stage 3/3.
  Finds, curates, and downloads 5–7 foundational papers for the niche.
  Priority mix: 1 survey + 1 seminal + 1 methodology + 2–3 recent/context.
  All found papers must be manually verified by the agent before presenting
  to user. Appends entries to references.bib. Downloads open-access PDFs.
  Output: scout_3_papers.md + scout_3_papers_v.md.
  Call after Skill 02 (ID Check) with CLEAR PATH or POSSIBLE verdict.
dependencies:
  - reports/scout_2_id.md (verdict must be CLEAR PATH or POSSIBLE)
next_skill: "04_lit-map"
---

# Skill 03 — Key Papers (Tìm bài báo nền tảng)

> **Skill 03/20** | Stage: SCOUT (3/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `AGENTS.md`

---

## Nhiệm vụ duy nhất

**Tìm, đánh giá, và tải 5–7 bài báo nền tảng** tạo thành "reading list" cốt lõi cho toàn bộ nghiên cứu.

---

## Input bắt buộc

```
reports/scout_1_crowd.md
reports/scout_2_id.md    ← Verdict phải là CLEAR PATH hoặc POSSIBLE
```

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define Search Parameters

From the input files, extract:
- **Topic keywords**: what to search for
- **Method keywords**: DiD? IV? RDD? → find papers using the same methodology
- **Context keywords**: Vietnam? Developing countries? Manufacturing? Informal sector?

### Step 2 — Select 5–7 Papers by Composition

| Type | Count | Purpose |
|:-----|:------|:--------|
| **Survey / Review** | 1 | Understand the full landscape efficiently |
| **Seminal paper** | 1 | The founding paper that established this niche |
| **Methodology** | 1 | The paper establishing the identification method to be used |
| **Context / Recent** | 2–3 | Most recent papers; papers in similar developing-country contexts |
| **Closest competitor** | 1 | Paper most similar to the user's intended study |

**Search sources (priority order):**
1. Google Scholar
2. NBER Working Papers (nber.org)
3. SSRN (ssrn.com)
4. Journal websites: AER, QJE, JPE, JDE, WBER, JHR, JOLE
5. Author homepages (via Google Scholar profiles)

### Step 3 — MANDATORY VERIFICATION BEFORE PRESENTING

Before presenting any paper to the user, verify each one individually:
- Does it actually exist? (Search Google Scholar for exact title + author)
- Is the year, journal, and author combination correct?
- Does the DOI resolve to the correct paper?

**DO NOT present papers that cannot be verified.** If a paper cannot be
confirmed as real, remove it from the list and search for a replacement.
This is not optional — hallucinated citations destroy academic credibility.

### Step 4 — Evaluate Each Verified Paper

For each paper:
```
- Full citation (Author, Year, Journal, Title)
- Role: [Survey / Seminal / Methodology / Context / Competitor]
- Identification strategy used
- Strength: [What makes their identification strong]
- Weakness: [Key limitation or untested assumption]
- Why selected: [Relevance to user's study — 1 sentence]
- Open access status: [✅ Available / ❌ Paywalled — DOI: ...]
```

### Step 5 — Download Open-Access PDFs

**Download sources (priority order):**
1. NBER — `nber.org/papers/w[NUMBER]`
2. SSRN — `ssrn.com/abstract/[ID]`
3. Author homepage (via Google Scholar profile)
4. Unpaywall API
5. OpenAlex

**⚠️ Open-access only. No copyright violations.**
If paywalled: record `❌ Paywalled — DOI: xxx` so user can obtain via library.

**Naming convention:**
`<year>_<first-author-lastname>_<2-3-keywords>.pdf`

Examples:
- `2010_dube_minimum-wage-employment.pdf`
- `2021_callaway-santanna_did-staggered.pdf`

**Save to:** `pdf/`

### Step 6 — Append to references.bib

Add a verified BibTeX entry for each paper to `references.bib`:

```bibtex
@article{dube2010minimum,
  title={Minimum Wage Effects Across State Borders: Estimates Using Contiguous Counties},
  author={Dube, Arindrajit and Lester, T. William and Reich, Michael},
  journal={Review of Economics and Statistics},
  volume={92},
  number={4},
  pages={945--964},
  year={2010},
  doi={10.1162/REST_a_00039}
}
```

Always include the DOI field if available.

### Step 7 — Generate Output Files

**`reports/scout_3_papers.md`** (English):
```markdown
# Key Papers: [Topic]
Date: [YYYY-MM-DD]
Total: [N] papers | PDFs downloaded: [N] | Paywalled: [N]
All citations verified: ✅ Yes

## Paper List

### 1. [Short cite: Author (Year)]
- **Full title:** [...]
- **Journal:** [...] | **Year:** [...] | **Citations:** [~N on Google Scholar]
- **Role:** [Survey / Seminal / Methodology / Context / Competitor]
- **Identification:** [Strategy] — Strength: [...] | Weakness: [...]
- **Why selected:** [1 sentence connecting to user's study]
- **PDF:** [✅ filename.pdf / ❌ Paywalled — DOI: 10.xxx/xxx]

### 2–7: [Repeat structure]

## Reading Priority
1. [Most critical paper] — Because: [reason]
2. [Second] — Because: [reason]
3. [Third] — Because: [reason]
```

**`reports/scout_3_papers_v.md`** (Vietnamese) — same structure, fully translated.

### Step 8 — Update _index.md

- Change Skill 03 from ⬜ → ✅.
- Key Decision entry: "Found [N] papers, [N] PDFs downloaded. Closest competitor: [citation]."

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

```
📚 Tìm được [N] bài báo nền tảng (đã xác minh tất cả):

1. [Author (Year)] — [Journal] — [Role]
   💡 [1 câu lý do chọn]

2. [Author (Year)] — [Journal] — [Role]
   💡 [1 câu lý do chọn]

[... và tiếp tục]

📥 PDF đã tải: [N] bài | Cần tải qua thư viện: [N] bài

Thứ tự đọc gợi ý: [1] → [2] → [3]

Bạn có muốn thay đổi bài nào không, hay tôi tiến hành lưu file và cập nhật references.bib?
```

**STEP D — COMMIT & HANDOFF:**

> *"✅ Xong Skill 03 — Key Papers. 🎉 Giai đoạn SCOUT hoàn thành!*
> *Bước tiếp theo: **Skill 04 — Literature Map** — xây dựng bản đồ trích dẫn rộng hơn (20–30 bài) để chuẩn bị cho phần Related Literature."*

---

## Self-check

- [ ] All 5–7 papers independently verified (title, author, journal, year)?
- [ ] Composition covers: 1 survey, 1 seminal, 1 methodology, 1 closest competitor?
- [ ] Each paper has a stated weakness (not just strengths)?
- [ ] PDFs named with correct convention and saved to `pdf/`?
- [ ] `references.bib` updated with DOI fields?
- [ ] NO unverified or hallucinated citations?
- [ ] Both output files written to `reports/`?

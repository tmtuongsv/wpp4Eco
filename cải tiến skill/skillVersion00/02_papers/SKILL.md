---
name: key-papers
description: >
  Skill 02/17 — SCOUT Stage 3/3.
  Finds, curates, and downloads 5-7 foundational papers for the niche.
  Priority mix: 1 survey + 1 seminal + 1 methodology + 2-3 recent/context.
  Appends to references.bib. Downloads open-access PDFs to pdf/.
  Output: scout_3_papers.md. Call after completing skill 01_id-check.
---

# 02_papers — Key Papers

> **Skill 02/17** | Stage: SCOUT (3/3)
> ⏱ ~60 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Tìm, chọn lọc và tải 5–7 bài báo nền tảng** — tập hợp "Key Papers" làm nền cho toàn bộ nghiên cứu.

---

## Input bắt buộc

Đọc 2 file này TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/scout_1_crowd.md
research/<tên-chủ-đề>/reports/scout_2_id.md
```

Nếu `scout_2_id.md` chưa có hoặc verdict là 🔴 → **dừng**, nhắc người dùng quay lại skill 01.

---

## Core Logic (AI Reasoning in English)

### Step 1 — Define Search Parameters

From the input files, extract:
- **Topic keywords:** What to search for.
- **Method keywords:** DiD? IV? RDD? → find papers using the same methodology.
- **Context keywords:** Vietnam? Developing countries? Manufacturing?

---

### Step 2 — Select 5–7 Papers by Composition

| Type | Count | Purpose |
|:-----|:------|:--------|
| **Survey/Review** | 1 | Understand the full landscape efficiently |
| **Seminal paper** | 1 | The "founding" paper of the niche |
| **Methodology** | 1 | The paper establishing the method to be used |
| **Context/Recent** | 2–3 | Most recent papers on topic; papers in similar contexts |
| **Closest competitor** | 1 | Paper most similar to the user's intended study → read most carefully |

**Search sources (priority order):**
1. Google Scholar
2. NBER Working Papers (nber.org)
3. SSRN (ssrn.com)
4. Journal websites (AER, QJE, JPE, JDE, WBER...)
5. EconLit (if available)

---

### Step 3 — Evaluate Each Paper

For each paper, record:
```
- Full citation (Author, Year, Journal, Title)
- Role: [Survey / Seminal / Methodology / Context / Competitor]
- Identification strategy used
  - Strength: [What makes their identification strong]
  - Weakness: [Key limitation or untested assumption]
- Why selected: [Relevance to user's study]
- Open access status: [✅ Available / ❌ Paywalled — DOI: ...]
```

---

### Step 4 — Download PDFs (Open-Access Only)

**Download sources (priority order):**
1. SSRN — `ssrn.com/abstract/[ID]`
2. NBER — `nber.org/papers/w[NUMBER]`
3. Author homepage (via Google Scholar profile)
4. Unpaywall / open.library
5. arXiv

**Naming convention:**
```
<year>_<first-author-lastname>_<2-3-keywords>.pdf
```
Examples:
- `2010_dube_minimum-wage-employment.pdf`
- `2021_callaway-santanna_did-staggered.pdf`

**Save to:** `research/<topic-name>/pdf/`

> ⚠️ **Open-access only. No copyright violations.**
> If paywalled: record `❌ Paywalled — DOI: xxx` so user can download via library.

---

### Step 5 — Append to `references.bib`

Add a BibTeX entry for each paper to `research/<topic-name>/references.bib`.

```bibtex
@article{dube2010minimum,
  title={Minimum Wage Effects Across State Borders: Estimates Using Contiguous Counties},
  author={Dube, Arindrajit and Lester, T. William and Reich, Michael},
  journal={Review of Economics and Statistics},
  volume={92},
  number={4},
  pages={945--964},
  year={2010}
}
```

---

### Step 6 — Generate Output Files

**`scout_3_papers.md`** (English):
```markdown
# Key Papers: [Topic]
Date: [YYYY-MM-DD]
Total: [N] papers | PDFs downloaded: [N] | Paywalled: [N]

## Paper List

### 1. [Short cite: Author (Year)]
- Full title: [...]
- Journal: [...] | Citations: [~N on Google Scholar]
- Role: [Survey / Seminal / Methodology / Context / Competitor]
- Identification: [Strategy] — Strength: [...] | Weakness: [...]
- Why selected: [...]
- PDF: [✅ filename.pdf / ❌ DOI: 10.xxx/xxx]

### 2–7: [...]

## Reading Priority
1. [Most critical] — Because: [...]
2. [Second] — Because: [...]
```

**`scout_3_papers_v.md`** (Vietnamese) — same structure, fully translated.

---

### Step 7 — Update `_index.md`

Change skill 02 from ⬜ → ✅. Log the number of papers and PDFs downloaded.

---

## Self-check (Trước khi sang skill 03)

- [ ] Có đủ 5–7 bài không? Có ít nhất 1 survey, 1 seminal, 1 methodology không?
- [ ] Có bài "closest competitor" (bài gần giống ý tưởng nhất) chưa?
- [ ] Mỗi bài đã có ghi chú về identification strength/weakness chưa?
- [ ] `references.bib` đã được append đầy đủ chưa?
- [ ] PDF đã đặt tên đúng convention và lưu đúng thư mục chưa?
- [ ] Cả hai file output đã có trong `reports/` chưa?

---

## Ví dụ mẫu

**Chủ đề:** Minimum wage & employment — Vietnam

```
Key Papers (6 bài):

1. Neumark & Wascher (2007) JEL — SURVEY
   Role: Comprehensive survey of both sides of the MW debate
   ID: Meta-analysis | PDF: ✅ 2007_neumark_minwage-survey.pdf

2. Dube, Lester & Reich (2010) REStat — SEMINAL + COMPETITOR
   Role: Establishes contiguous county DiD design
   ID: DiD (geographic border) — Strong: controls regional trends
   Weakness: US-specific, no informal sector | PDF: ✅ 2010_dube_minwage-employment.pdf

3. Callaway & Sant'Anna (2021) JoE — METHODOLOGY
   Role: Corrects aggregation bias in staggered DiD (essential for VN context)
   ID: Staggered DiD | PDF: ✅ 2021_callanna_did-staggered.pdf

4. Cengiz et al. (2019) QJE — COMPETITOR
   ID: DiD + bunching | PDF: ✅ 2019_cengiz_minwage-lowwage.pdf

5. Nguyen & Nguyen (2022) Scopus — CONTEXT (Vietnam)
   ID: OLS (weak) — directly shows the GAP we are filling
   PDF: ❌ DOI: 10.1016/j.xxx
```

---

## Chuyển tiếp

> ✅ Xong skill 02 — Key Papers.
> 🎉 **Giai đoạn SCOUT hoàn thành!**
> **Bước tiếp theo:** Gọi skill **03_autopsy**
> *"Bây giờ chúng ta sẽ đọc thật sâu 3 bài quan trọng nhất để tìm ra lỗ hổng cụ thể."*

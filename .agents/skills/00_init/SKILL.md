---
name: init
skill_number: "00/20"
stage: SETUP
description: >
  Skill 00/20 — SETUP.
  Initializes the project directory structure, creates _index.md,
  copies required template files, and confirms the environment is
  ready before any research work begins.
  Output: research/<topic>/_index.md and full directory tree.
  Call once at the very beginning of every new research project.
dependencies: none
next_skill: "01_crowd"
---

# Skill 00 — Init (Khởi tạo dự án)

> **Skill 00/20** | Stage: SETUP
> ⏱ ~10 phút
> 📖 Yêu cầu: `AGENTS.md` đã có trong `.agents/`

---

## Nhiệm vụ duy nhất

**Tạo toàn bộ cấu trúc thư mục và file nền** cho dự án nghiên cứu mới. Chỉ làm việc này — không bắt đầu phân tích topic.

---

## Input

Người dùng cung cấp: **Chủ đề nghiên cứu** (1–3 câu mô tả sơ bộ).

Nếu người dùng chưa có topic rõ ràng, hỏi:
> *"Bạn đang quan tâm đến lĩnh vực kinh tế nào? Ví dụ: lao động, tài chính phát triển, kinh tế đô thị... Chúng ta sẽ làm rõ dần ở các bước sau, bây giờ chỉ cần một từ khóa đủ để đặt tên thư mục."*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Derive Project Folder Name

Convert the user's topic description into a kebab-case folder name:
- Keep it short (3–5 words max)
- All lowercase, hyphens only, no special characters
- Examples:
  - "Tác động lương tối thiểu đến việc làm phi chính thức ở VN" → `minimum-wage-informality-vietnam`
  - "FDI và năng suất doanh nghiệp" → `fdi-firm-productivity`
  - "Biến đổi khí hậu và di cư nội địa" → `climate-change-internal-migration`

Present the proposed folder name to the user and ask for confirmation
before creating anything.

### Step 2 — Create Directory Structure

Create the following structure under `research/<topic-name>/`:

```
research/<topic-name>/
├── AGENTS.md                   ← Copy from .agents/AGENTS.md
├── _index.md                   ← Initialize with template below
├── template.docx               ← Copy from .agents/templates/
├── apa.csl                     ← Copy from .agents/templates/
├── references.bib              ← Empty file, ready for entries
├── pdf/                        ← Empty, for downloaded papers (Skill 03)
├── data/
│   ├── raw/                    ← Empty, for original data files
│   ├── clean/                  ← Empty, for processed data
│   └── final/                  ← Empty, for analysis-ready data
├── code/                       ← Empty, for R scripts
├── output/
│   ├── tables/                 ← Empty, for regression tables
│   └── figures/                ← Empty, for plots
└── reports/                    ← Empty, all skill outputs go here
```

### Step 3 — Initialize _index.md

Write the following template to `research/<topic-name>/_index.md`:

```markdown
# Project Index: <topic-name>

## Header
| Field | Value |
|:------|:------|
| Topic | <topic-name> |
| Started | <YYYY-MM-DD> |
| Target Journal | — |
| Identification Strategy | — |
| Headline Result | — |

## Skill Progress
| # | Skill | Status | Completed |
|:--|:------|:-------|:----------|
| 00 | Init | 🔄 | — |
| 01 | Crowd Check | ⬜ | — |
| 02 | ID Check | ⬜ | — |
| 03 | Key Papers | ⬜ | — |
| 04 | Literature Map | ⬜ | — |
| 05 | Autopsy | ⬜ | — |
| 06 | Gap Finder | ⬜ | — |
| 07 | Pitch | ⬜ | — |
| 08 | Var Map | ⬜ | — |
| 09 | Sources | ⬜ | — |
| 10 | Pipeline | ⬜ | — |
| 11 | Data Code | ⬜ | — |
| 12 | Estimand | ⬜ | — |
| 13 | Assumptions | ⬜ | — |
| 14 | Regress | ⬜ | — |
| 15 | Robust | ⬜ | — |
| 16 | Intro | ⬜ | — |
| 17 | Body | ⬜ | — |
| 18 | Referee | ⬜ | — |
| 19 | Submit | ⬜ | — |
| 20 | R&R | ⬜ | — |

## Key Decisions Log
| Skill | Decision | Rationale |
|:------|:---------|:----------|
| — | — | — |

## Active Warnings
_None_
```

### Step 4 — Verify Environment

Check that the following files exist in `.agents/templates/`:
- `template.docx`
- `apa.csl`

If either is missing, warn the user in Vietnamese:
> *"Tôi không tìm thấy file [tên file] trong `.agents/templates/`. File này cần thiết để render sang Word/PDF sau này. Bạn có thể tải template.docx mẫu từ Quarto (https://quarto.org) và file apa.csl từ Zotero Style Repository (https://www.zotero.org/styles). Lưu cả hai vào `.agents/templates/` trước khi tiếp tục."*

Do NOT stop the pipeline if these files are missing — just warn and continue.
The user can add them later before Skill 17.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**

Trình bày với người dùng:
```
Tôi sẽ tạo thư mục dự án với tên: `research/[tên-thư-mục]/`

Cấu trúc gồm:
  ✅ _index.md (theo dõi tiến độ 21 bước)
  ✅ references.bib (danh mục tài liệu tham khảo)
  ✅ Các thư mục: pdf/, data/, code/, output/, reports/

Bạn xác nhận tên thư mục `[tên-thư-mục]` là ổn chưa?
Hay bạn muốn đổi tên khác?
```

**STEP D — COMMIT & HANDOFF:**

After user confirms:
1. Create all directories and files.
2. Update `_index.md`: Skill 00 → ✅, date filled.
3. Announce:

> *"✅ Xong Skill 00 — Dự án đã được khởi tạo tại `research/[tên-thư-mục]/`.*
> *Bước tiếp theo: **Skill 01 — Crowd Check** — chúng ta sẽ đánh giá xem ngách nghiên cứu này đang cạnh tranh ở mức độ nào."*

---

## Self-check

- [ ] Folder name is kebab-case, lowercase, no spaces?
- [ ] All 9 subdirectories created?
- [ ] `_index.md` has all 21 skills listed as ⬜ (except 00 = ✅)?
- [ ] `references.bib` exists as an empty file?
- [ ] User was warned if `template.docx` or `apa.csl` are missing?

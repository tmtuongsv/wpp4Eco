# Changelog — v00 → v01

## Thay đổi cấu trúc

| Hạng mục | v00 (cũ) | v01 (mới) |
|:---------|:---------|:----------|
| File context gốc | `SHARED_PRINCIPLES.md` | `AGENTS.md` (chuẩn Antigravity 2.0) |
| Vị trí skill files | Rải rác ở root | `.agents/skills/` |
| Số lượng skills | 18 (00–17) | 21 (00–20) |
| File output | `.md` + `.qmd` cơ bản | `.qmd` với YAML header chuẩn xelatex |

## Skills mới thêm

| Skill | Tên | Lý do thêm |
|:------|:----|:-----------|
| 00 | Init | Tách khởi tạo thư mục ra khỏi Crowd Check |
| 04 | Literature Map | Lấp khoảng trống: 5–7 papers → 20–30 papers có tổ chức |
| 20 | R&R | Hầu hết bài đều có R&R — kỹ năng NCS VN rất yếu |

## Skills đánh số lại

| Skill cũ | Skill mới | Tên |
|:---------|:----------|:----|
| 00 | 01 | Crowd Check |
| 01 | 02 | ID Check |
| 02 | 03 | Key Papers |
| 03 | 05 | Autopsy (+2 do thêm 00_init và 04_lit-map) |
| 04 | 06 | Gap Finder |
| 05 | 07 | Pitch |
| 06 | 08 | Var Map |
| 07 | 09 | Sources |
| 08 | 10 | Pipeline |
| 09 | 11 | Data Code |
| 10 | 12 | Estimand |
| 11 | 13 | Assumptions |
| 12 | 14 | Regress |
| 13 | 15 | Robust |
| 14 | 16 | Intro |
| 15 | 17 | Body |
| 16 | 18 | Referee |
| 17 | 19 | Submit |

## Thay đổi nội dung chính

### AGENTS.md (thay SHARED_PRINCIPLES.md)
- Thêm Section 4: Standard Interaction Protocol (4 bước A→D)
- Thêm Section 5: .qmd template chuẩn với xelatex (fix lỗi PDF tiếng Việt)
- Thêm Section 7: _index.md structure với Key Decisions Log
- Thêm Section 11: Dependency Chain đầy đủ

### Skill 02 (ID Check, cũ: 01)
- Thêm exit paths cụ thể khi NO CLEAN ID: 3 alternative topics với ID path hints

### Skill 03 (Key Papers, cũ: 02)
- Thêm MANDATORY VERIFICATION bước — AI phải xác minh từng paper trước khi present

### Skill 07 (Pitch, cũ: 05)
- Items 5, 8, 11 được đánh dấu USER DECISION — AI draft nhưng không finalize
- Thêm 3 quality gates cụ thể

### Skill 09 (Sources, cũ: 07)
- Thêm HALLUCINATION RISK warning
- Thêm Feedback Loop với Skill 08 khi data không available
- Thêm MANDATORY VERIFICATION GATE — hard stop, chờ user confirm

### Skill 11 (Data Code, cũ: 09)
- Hỏi actual column names TRƯỚC khi viết code
- Placeholder được đánh dấu rõ ràng bằng `# TODO:` comments
- Thêm quality check section in script (print row counts, missing values)

### Skill 13 (Assumptions, cũ: 11)
- Thêm 3 remediation options cụ thể khi test FAIL (không chỉ "STOP")
- Thêm warning về Staggered DiD: TWFE biased → phải dùng Sun-Abraham hoặc CS

### Skill 16 (Intro, cũ: 14)
- AI tự extract headline number từ empirics files → confirm với user
- Không viết Introduction cho đến khi user confirm số liệu chính

### Skill 20 (R&R — hoàn toàn mới)
- Xử lý cả R&R lẫn Reject
- Phân loại comment theo severity và pattern
- Draft response letter với structure chuẩn
- Action list có priority order và thời gian ước tính

### README.md
- Thêm hướng dẫn cài đặt R packages
- Thêm hướng dẫn render .qmd
- Bỏ con số "19 giờ" khỏi context misleading
- Thêm FAQ section
- Thêm phần "Thiết kế hệ thống" giải thích cơ chế hoạt động

### START_HERE.md
- Thêm 3 cổng bắt buộc với điều kiện rõ ràng
- Thêm bảng "Quyết định then chốt đã đưa ra"
- Thêm checklist prerequisite trước Skill 00

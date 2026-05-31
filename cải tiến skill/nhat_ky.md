# Nhật ký Dự án — Econ Research AI Skill System
> Lưu vết toàn bộ quá trình xây dựng và cải tiến bộ skill
> Thư mục gốc: `/home/tmt/3may/wpp4Eco/`

---

## 📅 2026-05-23 — Session 1 (Khởi động)

### Việc đã làm

**1. Phân tích bộ skill gốc (6 skills)**
- Đọc toàn bộ 6 SKILL.md trong `.agents/skills/`
- Kết luận: Bộ skill tốt về nội dung nhưng mỗi skill xử lý quá nhiều nhiệm vụ (5-8 task/skill) → người dùng mới bị choáng

**2. Thảo luận chiến lược thương mại hóa**
- MVP ưu tiên: Cohort course (Bước 2) cho NCS
- Mục tiêu scale: SaaS app (Bước 3) sau khi validate
- Tạo: `phân phối/ke_hoach_phan_phoi.md`
- Tạo: `cải tiến skill/ke_hoach_cai_tien.md`

**3. Quyết định kiến trúc: Chia 6 → 18 Micro-skills**
- Nguyên tắc: 1 skill = 1 giờ = 1 nhiệm vụ duy nhất
- Đặt tên theo folder có số thứ tự: `00_crowd`, `01_id-check`,...
- Tạo thư mục: `cải tiến skill/skillVersion00/`

**4. Xây dựng Infrastructure**
- `SHARED_PRINCIPLES.md` — Triết lý và quy tắc dùng chung
- `README.md` — Hướng dẫn sử dụng toàn bộ hệ thống
- `START_HERE.md` — Bản đồ 18 bước + tracking trạng thái

**5. Viết 6 skills đầu (phiên bản Tiếng Việt thuần)**
- `00_crowd` — Crowd Check ✅
- `01_id-check` — ID Check ✅
- `02_papers` — Key Papers ✅
- `03_autopsy` — Autopsy ✅
- `04_gap` — Gap Finder ✅
- `05_pitch` — Pitch ✅

**6. Quyết định chuyển sang format Hybrid (cuối session)**
- Lý do: AI reasoning bằng tiếng Anh → chất lượng phân tích cao hơn
- Nguyên tắc mới: Core Logic & AI reasoning → Tiếng Anh | Giao tiếp người dùng & Output → Tiếng Việt
- Hành động: Viết lại 6 skills theo format Hybrid ✅ **Đã hoàn thành trong cùng session**

**7. Viết lại 6 skills → Format Hybrid ✅**
- `00_crowd` — Rewritten ✅
- `01_id-check` — Rewritten ✅
- `02_papers` — Rewritten ✅
- `03_autopsy` — Rewritten ✅
- `04_gap` — Rewritten ✅
- `05_pitch` — Rewritten ✅
- Tạo `nhat_ky.md` (file nhật ký này) ✅

### Việc cần làm tiếp (Session 2)
- [ ] Viết lại 6 skills (00–05) theo format Hybrid
- [ ] Test 6 skills với 2 NCS hiện tại (ít nhất 1 chủ đề thực tế)
- [ ] Ghi lại feedback vào nhật ký
- [ ] Điều chỉnh nếu cần, sau đó viết tiếp GĐ DATA (skill 06–09)

### Cây thư mục hiện tại
```
wpp4Eco/
├── .agents/skills/            ← Bộ skill gốc (6 skills cũ)
├── research/                  ← 4 dự án nghiên cứu đang có
│   ├── cbdc-neutrality-banking/
│   ├── crypto-stock-influence/
│   ├── green-growth-global/
│   └── green-innovation-vietnam/
├── cải tiến skill/
│   ├── ke_hoach_cai_tien.md
│   ├── nhat_ky.md             ← File này
│   └── skillVersion00/        ← Bộ skill mới (18 micro-skills)
│       ├── SHARED_PRINCIPLES.md
│       ├── README.md
│       ├── START_HERE.md
│       ├── 00_crowd/SKILL.md  (cần rewrite → Hybrid)
│       ├── 01_id-check/SKILL.md (cần rewrite → Hybrid)
│       ├── 02_papers/SKILL.md   (cần rewrite → Hybrid)
│       ├── 03_autopsy/SKILL.md  (cần rewrite → Hybrid)
│       ├── 04_gap/SKILL.md      (cần rewrite → Hybrid)
│       └── 05_pitch/SKILL.md    (cần rewrite → Hybrid)
└── phân phối/
    └── ke_hoach_phan_phoi.md
```

---

## 📅 [Today] — Session 2 (Data Stage - Part 1)

### Việc đã làm
**1. Trả lời câu hỏi học thuật**
- Giải thích thuật ngữ "Identification Strategy" theo cách sư phạm, dễ hiểu cho ECR (Nhấn mạnh sự khác biệt giữa Correlation và Causation).
- Phân tích cách hệ thống 18 skills duy trì ngữ cảnh (context) thông qua `_index.md`, `SHARED_PRINCIPLES.md` và `START_HERE.md` thay vì phụ thuộc vào bộ nhớ ngắn hạn của AI. Cập nhật giải thích này vào file `README.md`.

**2. Cập nhật Hiến pháp (SHARED_PRINCIPLES)**
- Thêm quy tắc ép buộc: Mọi dữ liệu phải lưu dưới dạng `.csv`.
- Thêm quy tắc ngôn ngữ: Ngôn ngữ xử lý và chạy mô hình duy nhất là **R** (dùng tidyverse/dplyr).

**3. Viết toàn bộ 4 skills GĐ DATA (Format Hybrid)**
- `06_varmap` — Var Map (Bản đồ biến số) ✅
- `07_sources` — Sources (Nguồn dữ liệu — đã update chỉ dẫn tải CSV) ✅
- `08_pipeline` — Pipeline (Thiết kế luồng bằng tư duy R/dplyr) ✅
- `09_code` — Data Code (Tạo file script R chuẩn tidyverse xuất file CSV) ✅

**4. Viết toàn bộ 4 skills GĐ EMPIRICS (Format Hybrid)**
- `10_estimand` — Estimand (Toán học hóa câu hỏi thành phương trình) ✅
- `11_assume` — Assumptions (Kiểm định giả thuyết nhận dạng bằng biểu đồ R) ✅
- `12_regress` — Regress (Chạy mô hình `fixest` và xuất bảng `modelsummary`) ✅
- `13_robust` — Robust (Thiết kế Placebo test, Alternative Spec để đập phá kết quả) ✅

**5. Viết 2 skills GĐ WRITER (Format Hybrid)**
- `14_intro` — Intro (Công thức 6 đoạn văn chuẩn AER/QJE) ✅
- `15_body` — Body (Lắp ráp Data, Strategy, Results, Conclusion với Quarto) ✅

**6. Viết 2 skills GĐ FINALIZE (Format Hybrid)**
- `16_referee` — Referee Shield (AI giả lập 3 phản biện khác nhau + Defense Strategy Table) ✅
- `17_submit` — Submit Package (Abstract chuẩn 4 câu, JEL, Cover Letter, Checklist) ✅

**7. Cập nhật kế hoạch `ke_hoach_cai_tien.md`**
- Nâng lên v2.0, ghi rõ R/CSV là tech stack bắt buộc.
- Cập nhật bảng trạng thái: toàn bộ 18 skills ✅ Hoàn thành.

### 🏁 Kết quả Session 2
**TOÀN BỘ 18 SKILLS ĐÃ HOÀN THÀNH.**
Pipeline từ 00_crowd → 17_submit đã được triển khai đầy đủ trong `skillVersion00/`.

### Việc cần làm tiếp
- [ ] Cho 2 NCS chạy thử toàn pipeline (từ skill 00).
- [ ] Thu thập feedback để cải tiến `skillVersion01`.
- [ ] Tạo `examples/` folder với topic mẫu (minimum wage VN).

---

## Quyết định kiến trúc quan trọng đã chốt

| Quyết định | Lựa chọn | Lý do |
|:-----------|:---------|:------|
| Số lượng skill | 18 micro-skills | 1 skill = 1 giờ = 1 nhiệm vụ |
| Ngôn ngữ SKILL.md | **Hybrid** (EN logic + VI giao tiếp) | AI reasoning tốt hơn bằng EN, UX tốt hơn cho người dùng VN bằng VI |
| Đặt tên folder | `00_crowd`, `01_id-check`,... | Số thứ tự + tên ngắn gợi nhớ |
| Lưu output | Theo tiền tố giai đoạn | `scout_`, `position_`, `data_`,... |
| Song ngữ output | Bắt buộc | `.md` (EN) + `_v.md` (VI) |
| Không ghi đè | Bắt buộc | Thêm version number nếu làm lại |

---

## 📅 2026-05-31 — Session 3 (Triển khai cấu trúc lên Antigravity)

### Việc đã làm
**1. Tái cấu trúc bộ skill chuẩn hóa**
- Chuyển toàn bộ 21 skills (từ bộ `skill write by claude v00`) vào cấu trúc chuẩn của hệ thống AI: `.agents/skills/[tên-skill]/SKILL.md`.
- Mỗi skill đều có thư mục riêng và khai báo độc lập để AI hiểu đúng ngữ cảnh.

**2. Cài đặt các file quy tắc cốt lõi**
- Chuyển các file quy tắc chung (`AGENTS.md`, `README.md`, `CHANGELOG.md`, `START_HERE.md`) ra thư mục gốc `.agents/`.
- Điều này giúp file `AGENTS.md` ("hiến pháp" của agent) sẵn sàng phát huy tác dụng ở tầng root.

**3. Tích hợp Templates**
- Khởi tạo thư mục `.agents/templates/`.
- Tải thành công file style citation `apa.csl` chuẩn hóa từ kho Zotero.
- Generate thành công file format `template.docx` mặc định thông qua công cụ Quarto.

### Kết quả
Toàn bộ hệ thống kỹ năng (từ 00_init tới 20_rr) cùng thư mục `.agents` đã chuẩn xác 100% so với cấu trúc được thiết kế. Cấu trúc đã sẵn sàng đưa vào test thực tế.

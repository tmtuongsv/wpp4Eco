# Dự án: CBDC Neutrality & Banking
Khởi tạo: 2026-04-08   Cập nhật lần cuối: 2026-04-08

## Trạng thái Pipeline
| GĐ | Skill | Trạng thái | File output chính |
|:---|:------|:-----------|:------------------|
| 1 | Econ Scout | ✅ Hoàn thành | scout_niche_check.md |
| 2 | Econ Position | ✅ Hoàn thành | position_pitch.md |
| 3 | Econ Data | ✅ Hoàn thành | data_plan.md |
| 4 | Econ Empirics | ✅ Hoàn thành | empirics_results.qmd |
| 5 | Econ Writer | ✅ Hoàn thành | draft_results.qmd |
| 6 | Econ Finalize | ✅ Hoàn thành | cover_letter.md |

## Thông tin Dự án
- **Câu hỏi nghiên cứu chính:** Does retail CBDC lead to bank disintermediation and affect credit supply differently across bank types?
- **Micro-gap đã chọn:** Heterogeneous Disintermediation Effects (Big vs. Small/Regional Banks).
- **Chiến lược nhận dạng:** Staggered Difference-in-Differences with Triple Interaction (DDD).
- **Dữ liệu chính:** City-level e-CNY pilot timelines + Bank-level balance sheets (Wind/CSMAR).
- **Tạp chí mục tiêu:** JMCB / JF / JME.
- **Deadline dự kiến:** TBD

## File trong dự án
- 📚 `references.bib` — 6 entries
- 📥 `pdf/` — 0 file PDF
- 🗃️ `data/` — raw: 2 files (`ecny_pilot_timeline.csv`, `sample_analysis_data.csv`) · clean: 0 file · final: 0 file
- 💻 `code/` — 0 scripts
- 📊 `output/` — 0 tables · 0 figures
- 📄 `reports/` — 8 files

## Ghi chú
- Đã hoàn thành khảo sát ngách GĐ1. 
- Phát hiện tiềm năng lớn ở mảng nghiên cứu thực nghiệm (Empirical) sử dụng dữ liệu thí điểm từ Trung Quốc/Ấn Độ thay vì các mô hình lý thuyết thuần túy.
- Vừa chạy `/gap_map` phân tích 3 bài nền tảng (Fernández-Villaverde, Ahnert, Niepelt).
- Khuyên dùng Gap 2 (Heterogeneous Disintermediation Effects) vì giải quyết đúng vấn đề chính sách trọng tâm (cứu các ngân hàng nhỏ) bằng thực chứng.
- Đã thu thập mẫu dữ liệu thực tế cho ICBC (đại diện Big Bank) và Bank of Ningbo (đại diện Regional Bank) để kiểm chứng sơ bộ tác động của e-CNY.

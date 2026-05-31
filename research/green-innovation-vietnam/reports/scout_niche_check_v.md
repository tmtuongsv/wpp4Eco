# Báo cáo Khảo sát Ngách: Tín dụng Xanh và Đổi mới Sáng tạo tại Việt Nam

## 1. Bản đồ Chiến trường
- **Mức độ cạnh tranh:** Đại dương Cam (Đã có nhiều bài về Tín dụng xanh & Hiệu quả ngân hàng, nhưng ít bài về tác động đến đổi mới sáng tạo ở cấp độ doanh nghiệp).
- **Xu hướng:** Đang lên (Rising). Tín dụng xanh là trọng tâm của COP26 và Chiến lược quốc gia về tăng trưởng xanh 2021-2030.
- **Hiện diện trên tạp chí top-5 gần đây:** Có rủi ro cạnh tranh từ các bài nghiên cứu về China (ví dụ: Green Credit Guidelines 2012 của Trung Quốc đã được khai thác mạnh trên *Journal of Public Economics* và *Journal of Corporate Finance*). Tuy nhiên, dữ liệu Việt Nam vẫn là một ngách mới (Emerging Market context).
- **Các nhóm/tác giả chủ chốt:** 
    - Nhóm nghiên cứu tại UEH, NEU, BUH (Việt Nam).
    - Các tác giả như Fan et al. (2021), Hu et al. (2021) trong bối cảnh Trung Quốc.

## 2. Đánh giá Chiến lược Nhận dạng
- **Câu hỏi nhân quả cốt lõi:** Liệu việc thắt chặt quy định tín dụng xanh có thúc đẩy (hay kìm hãm) hoạt động đổi mới sáng tạo xanh của doanh nghiệp Việt Nam?
- **Nguồn gốc nội sinh:** Doanh nghiệp đổi mới sáng tạo tốt có thể dễ dàng tiếp cận tín dụng xanh hơn (Reverse Causality).
- **Chiến lược khả thi:** **Difference-in-Differences (DID)** hoặc **Staggered DID**.
    - **Cú sốc:** Chỉ thị 03/CT-NHNN (2015) của Ngân hàng Nhà nước.
    - **Nhóm đối chứng (Treatment):** Doanh nghiệp thuộc các ngành "nâu" (ô nhiễm cao) bị hạn chế tín dụng hoặc doanh nghiệp vay vốn tại các ngân hàng tiên phong thực hiện Chỉ thị 03.
- **Dữ liệu cần:** Dữ liệu cấp doanh nghiệp (Firm-level data) bao gồm chi tiêu R&D hoặc số lượng bằng sáng chế xanh (Green Patents).
- **Kết luận:** 🟢 Rõ ràng. Có thể thực hiện DID nếu tiếp cận được dữ liệu doanh nghiệp niêm yết (HOSE/HNX) hoặc dữ liệu từ VHLSS/GSO.

## 3. Khả thi về Dữ liệu
- **Nguồn dữ liệu chính:** 
    1. FiinPro/Bloomberg/Refinitiv (cho doanh nghiệp niêm yết).
    2. Tổng cục Thống kê (GSO) - Điều tra doanh nghiệp hàng năm (hơi khó tiếp cận chi tiết).
    3. WIPO/IPPH (cho dữ liệu bằng sáng chế).
- **Công khai:** Một phần (Cần mua hoặc trích xuất từ báo cáo thường niên).
- **Thời gian thu thập ước tính:** 2-3 tuần.
- **Hạn chế dữ liệu chính:** Dữ liệu về R&D và bằng sáng chế tại Việt Nam thường mỏng và không đầy đủ như các nước phát triển.

## 4. Đánh giá Năng lực
- **Phần mềm cần:** Stata (ưu tiên cho DID) hoặc R.
- **Kỹ thuật kinh tế lượng cần nắm:** Fixed Effects, DID (Addressing parallel trends), Propensity Score Matching (PSM-DID).
- **Thời gian ước tính:** 4-6 tuần để hoàn thành mô hình sơ bộ.
- **Mức độ khả thi:** Trung bình (Thách thức nằm ở dữ liệu Patent/Innovation).

## 5. Rủi ro Xuất bản
- **Khả năng "low-hanging fruit":** Có, nếu sử dụng dữ liệu mới nhất (đến 2023) để đánh giá hậu Covid.
- **Tạp chí mục tiêu:** *Energy Economics* (Q1), *Journal of Cleaner Production* (Q1), *Economic Analysis and Policy* (Q1).
- **Timeline thực tế đến nộp bài:** 4-6 tháng.

## 6. Key Papers (5 bài nền tảng)
1. **Acemoglu et al. (2012), AER.** "Directed Technical Change and the Environment".
   - *Vai trò:* Seminal/Theory. Giải thích tại sao trợ cấp cho công nghệ sạch lại quan trọng.
2. **He et al. (2019), Journal of Cleaner Production.** "The impact of green credit policy on energy-intensive firms’ capital performance".
   - *Vai trò:* Methodology (DID). Bài mẫu về cách dùng Green Credit Guidelines làm cú sốc.
3. **Calel & Dechezleprêtre (2016), Review of Economics and Statistics.** "Environmental Policy and Directed Technological Change".
   - *Vai trò:* Empirical benchmark. Cách đo lường innovation bằng bằng sáng chế.
4. **Fan et al. (2021), Journal of Corporate Finance.** "Green credit policy and enterprise environmental efficiency".
   - *Vai trò:* Literature/Modern approach.
5. **Hu et al. (2021), Energy Economics.** "How does green credit affect carbon emissions? A study based on the continuous DID model".
   - *Vai trò:* Advanced Methodology.

## 7. Khuyến nghị
- **GO** — Đề tài rất tiềm năng và phù hợp với xu hướng chính sách hiện nay.
- **Rủi ro chính:** Thiếu dữ liệu Innovation (Patent) sạch tại Việt Nam.
- **Bước tiếp theo gợi ý:** Sử dụng lệnh `/gap_map` (Skill **econ-position**) để đào sâu vào 3 bài báo (1, 2, 4) và tìm ngách hẹp (micro-gap) cho bối cảnh Việt Nam.

## 8. Tài liệu đã lưu
- 📁 Thư mục chủ đề: `research/green-innovation-vietnam/`
- 📄 Báo cáo: `reports/scout_niche_check_v.md`
- 📥 PDF: (Cần tải về trong bước tiếp theo)
- 📚 References: Đã khởi tạo `references.bib`.

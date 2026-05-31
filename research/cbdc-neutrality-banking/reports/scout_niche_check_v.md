# Báo cáo Khảo sát Ngách: Tính trung lập của CBDC & Hệ thống Ngân hàng

## 1. Bản đồ Chiến trường
- **Mức độ cạnh tranh:** **Đại dương Đỏ (Lý thuyết)** / **Đại dương Xanh (Thực nghiệm)**. Các nghiên cứu lý thuyết về vấn đề phi trung gian hóa (disintermediation) đã khá bão hòa. Tuy nhiên, các nghiên cứu thực nghiệm sử dụng dữ liệu thực tế từ các chương trình thí điểm (ví dụ: Trung Quốc, Brazil, Ấn Độ) còn rất hiếm và có tiềm năng công bố rất cao.
- **Xu hướng:** **Đang lên mạnh**. Khi các ngân hàng trung ương lớn (ECB, RBI, BCB) chuyển sang giai đoạn thí điểm, nhu cầu về các phân tích thực nghiệm phục vụ chính sách đang ở mức cao nhất.
- **Hiện diện trên tạp chí top-5 gần đây:** **Cao**. Nhiều bài báo đã xuất hiện trên *AER*, *JPE*, *RES* và *JFE* trong năm 2023-2024.
- **Các nhóm/tác giả chủ chốt:**
    - **Dirk Niepelt** (Đại học Bern/Zurich) — Chuyên về tính trung lập tiền tệ.
    - **Fernández-Villaverde** (Penn) — Chuyên về cho vay của ngân hàng trung ương và quản trị.
    - **Ahnert et al.** (BIS/ECB) — Chuyên về ổn định tài chính và cạnh tranh.

## 2. Đánh giá Chiến lược Nhận dạng
- **Câu hỏi nhân quả cốt lõi:** Việc áp dụng CBDC bán lẻ có dẫn đến việc phi trung gian hóa ngân hàng (giảm tiền gửi và cung tín dụng) hay không?
- **Nguồn gốc nội sinh:** Sai lệch chọn lọc (selection bias) ở các thành phố thí điểm; thời điểm công bố CBDC có thể tương quan với các cú sốc kinh tế khác; quan hệ nhân quả ngược giữa sức khỏe ngân hàng và việc áp dụng CBDC.
- **Chiến lược khả thi:**
    - **Difference-in-Differences (DiD) so le:** Tận dụng việc triển khai đồng e-CNY theo từng đợt tại các thành phố ở Trung Quốc.
    - **Mô hình cấu trúc / Global Games:** Để đánh giá rủi ro rút tiền hàng loạt và ổn định tài chính.
    - **Thực nghiệm tự nhiên:** Xem xét các thay đổi chính sách đột ngột hoặc sự cố kỹ thuật trong hệ thống thí điểm.
- **Dữ liệu cần:** Bảng cân đối kế toán cấp ngân hàng (quý/tháng), khối lượng giao dịch CBDC cấp thành phố, khảo sát tiền gửi hộ gia đình.
- **Kết luận:** 🟢 **Lộ trình rõ ràng** cho các nghiên cứu thực nghiệm sử dụng DiD so le trên các dữ liệu thí điểm từ Châu Á hoặc Mỹ Latinh.

## 3. Khả thi về Dữ liệu
- **Nguồn dữ liệu chính:** Báo cáo thí điểm e-CNY (Trung Quốc), dữ liệu Sandbox của RBI (Ấn Độ), Cơ sở dữ liệu Wind Financial, BIS CBDC Tracker.
- **Công khai:** Một phần (Dữ liệu cấp ngân hàng có sẵn; dữ liệu sử dụng thực tế thường cần quyền truy cập tổ chức hoặc dùng biến đại diện - proxy).
- **Thời gian thu thập ước tính:** 4-6 tuần để làm sạch dữ liệu ngân hàng tần suất cao.
- **Hạn chế dữ liệu chính:** Thiếu nhật ký giao dịch cấp cá nhân (do bảo mật); khó tách biệt hiệu ứng CBDC với các ứng dụng thanh toán số khác (Alipay/WeChat).

## 4. Đánh giá Năng lực
- **Phần mềm cần:** Stata (cho kinh tế lượng vi mô/DiD) hoặc R (cho phân tích mạng lưới).
- **Kỹ thuật kinh tế lượng cần nắm:** Staggered DiD (Callaway & Sant’Anna, 2021), Event Studies, DSGE (nếu làm mở rộng lý thuyết).
- **Mức độ khả thi:** Cao (đối với các nhà nghiên cứu có nền tảng kinh tế lượng vững).

## 5. Rủi ro Xuất bản
- **Khả năng "low-hanging fruit":** **Trung bình**. Nhu cầu cao nhưng rào cản dữ liệu cũng lớn.
- **Tạp chí mục tiêu:** *Journal of Finance*, *Journal of Monetary Economics*, *Journal of Money, Credit and Banking*.
- **Timeline thực tế đến nộp bài:** 8-10 tháng.

## 6. Key Papers (6 bài nền tảng)
1. **Fernández-Villaverde et al. (2024)**, "Central Bank Digital Currency: Central Banking for All?", *Review of Economic Studies*.
   Vai trò: **Lý thuyết nền tảng** — Khám phá rủi ro phi trung gian hóa và "Kết quả Tương đương" (tính trung lập tiền tệ).
2. **Ahnert et al. (2024)**, "Digital Currencies and Bank Platform Competition", *Journal of Financial Economics*.
   Vai trò: **Cạnh tranh** — Phân tích cách CBDC ảnh hưởng đến sức mạnh thị trường của ngân hàng.
3. **Niepelt, D. (2024)**, "CBDC and Banks", *Journal of Money, Credit and Banking*.
   Vai trò: **Truyền dẫn chính sách** — Tập trung vào các điều kiện "Tương đương".
4. **Burlon et al. (2024)**, "The optimal amount of CBDC", *Journal of Monetary Economics*.
   Vai trò: **Phân tích đánh đổi** — Mô hình lý thuyết về hạn chế cung tín dụng.
5. **Kogan et al. (2024)**, "Speculative Dynamics in Cryptocurrency Markets", *Working Paper*.
   Vai trò: **Tâm lý nhà đầu tư** — Sự khác biệt giữa cầu crypto và cầu CBDC.
6. **BIS (2024)**, "CBDCs in emerging market economies", *BIS Papers*.
   Vai trò: **Khảo sát chính sách/Thực nghiệm** — Cung cấp dữ liệu cập nhật nhất về các chương trình thí điểm.

## 7. Khuyến nghị
- **Nên đi theo hướng (Lộ trình Đại dương Xanh):** Tập trung vào **Bằng chứng Thực nghiệm** từ các chương trình thí điểm e-CNY hoặc Ấn Độ bằng DiD so le. Hướng lý thuyết hiện đã quá đông đúc.
- **Rủi ro chính:** Quyền tiếp cận dữ liệu chi tiết về mức độ chấp nhận CBDC cấp thành phố.
- **Bước tiếp theo gợi ý:** Tìm kiếm các biến đại diện (proxy) cho mức độ chấp nhận e-CNY (ví dụ: lượng tìm kiếm hoặc lượt tải ứng dụng) nếu dữ liệu chính thức bị hạn chế.

## 8. Tài liệu đã lưu
- 📁 Thư mục chủ đề: `research/cbdc-neutrality-banking/`
- 📄 Báo cáo: `reports/scout_niche_check_v.md`
- 📚 Tham chiếu đã thêm vào: `references.bib`

# Pitch Nghiên cứu: CBDC, Sự khác biệt loại hình Ngân hàng và Cung tín dụng

## 1. Câu hỏi nghiên cứu
**Sự ra đời của CBDC bán lẻ có dẫn đến tình trạng phi trung gian hóa ngân hàng (disintermediation) không, và hiệu ứng này khác biệt như thế nào giữa các nhóm ngân hàng (ngân hàng lớn vs. ngân hàng nhỏ/địa phương)?**

## 2. Khoảng trống nghiên cứu (Micro-Gap)
Các nghiên cứu lý thuyết hiện tại (như Fernández-Villaverde và cộng sự, 2024; Niepelt, 2024) thường tập trung vào "Kết quả tương đương" (Equivalence Result) hoặc sự sụt giảm tiền gửi trên toàn hệ thống ngân hàng đồng nhất. Điều này bỏ qua một thực tế quan trọng là **sự khác biệt về loại hình ngân hàng (bank heterogeneity)**. Các ngân hàng lớn có nguồn vốn đa dạng và uy tín "Quá lớn để sụp đổ" (Too Big to Fail), trong khi các ngân hàng nhỏ/địa phương lại phụ thuộc nặng nề vào tiền gửi dân cư. Chưa có nghiên cứu thực chứng nào sử dụng phương pháp triển khai thí điểm loang (staggered pilot rollouts) để chỉ ra **tác động khác biệt** này — một thông tin cốt lõi để các ngân hàng trung ương thiết kế hạn mức nắm giữ và hệ thống phân tầng.

## 3. Đóng góp của nghiên cứu
- **Xác thực thực chứng:** Cung cấp bằng chứng thực nghiệm đầu tiên về kênh phi trung gian hóa sử dụng dữ liệu thí điểm CBDC thực tế (e-CNY hoặc Digital Rupee).
- **Sơ đồ hóa sự khác biệt:** Xác định loại hình ngân hàng nào "dễ tổn thương" nhất trước CBDC, vượt xa các hiệu ứng vĩ mô tổng thể.
- **Giá trị chính sách:** Góp ý cho việc thiết kế các tính năng kỹ thuật của CBDC (như không trả lãi, hạn mức cá nhân) để ngăn chặn bất ổn tài chính ở khu vực ngân hàng địa phương.

## 4. Chiến lược nhận dạng (Identification Strategy)
Sử dụng phương pháp **Difference-in-Differences loang (Staggered DiD)** kết hợp với **Tương tác ba chiều (Triple-Interaction - DDD)**:
- **Nhóm đối chứng (Treatment Group):** Các ngân hàng hoạt động tại các thành phố triển khai thí điểm CBDC (theo lộ trình thời gian khác nhau).
- **Nhóm kiểm soát (Control Group):** Các ngân hàng tương đương ở các thành phố chưa thí điểm.
- **Chiều khác biệt (Heterogeneity):** Tương tác hiệu ứng điều trị với biến giả `Ngân_hàng_nhỏ` (xác định qua tài sản hoặc phân tầng ngân hàng).

**Phương trình hồi quy:**
$$Y_{i,c,t} = \alpha + \beta (Pilot\_City_c \times Post_t \times Small\_Bank_i) + \gamma X_{i,t} + \theta_c + \delta_t + \epsilon_{i,c,t}$$
*Trong đó Y là Tăng trưởng tiền gửi hoặc Cung tín dụng; $\theta_c$ và $\delta_t$ là hiệu ứng cố định theo thành phố và thời gian.*

## 5. Mục tiêu
- **Tạp chí mục tiêu:** Journal of Monetary Economics (JME), Journal of Finance (JF), hoặc Journal of Financial Intermediation (JFI).
- **Mã JEL:** E42, E58, G21.

## 6. Dữ liệu cần thiết
- **Lộ trình thí điểm:** Các thông báo chính thức về các giai đoạn mở rộng thí điểm e-CNY.
- **Dữ liệu ngân hàng:** Báo cáo cân đối kế toán hàng quý của các ngân hàng thương mại, cổ phần và nông thôn (Cơ sở dữ liệu Wind / Bankscope).
- **Biến kiểm soát:** GDP thành phố, dân số và chỉ số phát triển tài chính khu vực.

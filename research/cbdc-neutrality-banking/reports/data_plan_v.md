# Kế hoạch Dữ liệu: CBDC, Sự khác biệt loại hình Ngân hàng và Cung tín dụng

## 1. Nguồn dữ liệu

| Tập dữ liệu | Nguồn | Khả năng tiếp cận | Tần suất |
|:------------|:------|:------------------|:---------|
| **Lộ trình thí điểm CBDC** | PBoC / Thông báo công khai | Công khai/OSINT | Theo sự kiện |
| **Bảng cân đối kế toán ngân hàng**| Wind Terminal / CSMAR | Chuyên nghiệp | Hàng quý |
| **Biến vĩ mô cấp thành phố** | CEIC / Tổng cục Thống kê | Tổ chức | Hàng năm/quý |
| **Chỉ số Tài chính số** | Chỉ số Tài chính số ĐH Bắc Kinh | Nghiên cứu học thuật | Hàng năm |

## 2. Định nghĩa các biến số

### 2.1. Biến phụ thuộc ($Y$)
- `dep_growth`: Tỷ lệ tăng trưởng tiền gửi hàng quý ($ \frac{D_t - D_{t-1}}{D_{t-1}} $).
- `loan_growth`: Tỷ lệ tăng trưởng dư nợ cho vay hàng quý ($ \frac{L_t - L_{t-1}}{L_{t-1}} $).
- `npl_ratio`: Tỷ lệ nợ xấu (để kiểm soát rủi ro).

### 2.2. Biến độc lập chính
- `pilot_city`: Biến giả = 1 nếu thành phố nằm trong vùng thí điểm e-CNY.
- `post_treatment`: Biến giả = 1 sau thời điểm triển khai thí điểm tại thành phố $c$.
- `small_bank`: Biến giả = 1 đối với các Ngân hàng Thương mại Nông thôn, Ngân hàng Thôn bản; = 0 đối với các Ngân hàng Quốc doanh (Big 6) và Ngân hàng Cổ phần lớn.

### 2.3. Biến kiểm soát
- **Cấp ngân hàng:** Quy mô tài sản (Log), ROA, Hệ số an toàn vốn (CAR), Đòn bẩy.
- **Cấp thành phố:** GDP bình quân đầu người (Log), Tăng trưởng dân số, Chỉ số bán lẻ.

## 3. Chiến lược làm sạch & Hợp nhất dữ liệu

### 3.1. Các bước làm sạch
1. **Xử lý giá trị ngoại lai:** Winsorize các biến liên tục ở mức 1% và 99%.
2. **Dữ liệu thiếu:** Loại bỏ các quan sát ngân hàng-quý thiếu dữ liệu tài sản tổng hoặc tiền gửi cốt lõi.
3. **Kiểm tra tính logic:** Đảm bảo `Tổng_cho_vay <= Tổng_tài_sản`.

### 3.2. Chiến lược hợp nhất (Merge)
- Ghép nối ngân hàng với thành phố dựa trên **vị trí trụ sở chính** (đóng vai trò đại diện cho khu vực chịu tác động thí điểm chính).
- *Cải tiến:* Nếu có dữ liệu cấp chi nhánh, sẽ tính toán chỉ số tiếp xúc trọng số dựa trên số lượng chi nhánh tại các thành phố thí điểm so với không thí điểm.

## 4. Ràng buộc mẫu (Sampling)
- **Giai đoạn:** Quý 1/2018 đến Quý 1/2025 (bao phủ giai đoạn trước và các giai đoạn mở rộng thí điểm).
- **Phạm vi:** Tất cả các ngân hàng thương mại tại Trung Quốc đại lục có báo cáo dữ liệu trong CSMAR/Wind.

## 5. Vấn đề phát sinh & Giải pháp
- **Vấn đề:** Các ngân hàng nông thôn thường công bố thông tin tự nguyện (không bắt buộc).
- **Giải pháp:** Sử dụng mô hình lựa chọn Heckman (Heckman selection model) hoặc tập trung vào mẫu bảng cân đối (balanced panel) của các ngân hàng tham gia báo cáo đều đặn.

# Codebook Dữ liệu: Tài chính Xanh và Đổi mới Sáng tạo Carbon thấp ở các Thị trường Mới nổi

> **Bộ dữ liệu gốc:** `data/final/analysis_green_finance.rds` (R Format), `analysis_green_finance.dta` (Stata Format) & `analysis_green_finance.csv` (CSV Format)  
> **Ngôn ngữ:** Tiếng Việt (Vietnamese)  
> **Trạng thái:** ✅ Thiết lập hoàn tất  

---

## 1. Danh mục các Biến số (Variable Dictionary)

### 1.1. Các Biến định danh (Identifier Variables)
| Tên biến | Nhãn biến (Label) | Kiểu dữ liệu | Thang đo | Nguồn dữ liệu | Mô tả & Cách xây dựng |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `country` | Tên quốc gia | Chuỗi (String) | Định danh | World Bank | Tên đầy đủ của quốc gia nhận đầu tư (ví dụ: `Vietnam`, `Brazil`). |
| `iso3` | Mã quốc gia ISO-3 | Chuỗi (String) | Định danh | World Bank | Mã định danh 3 ký tự tiêu chuẩn quốc tế (ví dụ: `VNM`, `BRA`). Khóa chính để ghép nối dữ liệu. |
| `year` | Năm quan sát | Số nguyên (Integer) | Thời gian (Năm) | Lịch vĩ mô | Năm dương lịch quan sát ($t \in [2010, 2024]$). Khóa chính để ghép nối dữ liệu. |

---

### 1.2. Các Biến phụ thuộc (Dependent Variables)
| Tên biến | Nhãn biến (Label) | Kiểu dữ liệu | Đơn vị | Nguồn dữ liệu | Cách xây dựng & Công thức |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `pat_tot` | Tổng lượng sáng chế xanh | Số thực (Float) | Số lượng đơn | WIPO / PATSTAT | Tổng đơn đăng ký sáng chế xanh theo mã IPC Green Inventory nộp tại nước tiếp nhận. |
| `pat_inv` | Bằng sáng chế sáng chế xanh | Số thực (Float) | Số lượng đơn | WIPO / PATSTAT | Lượng đơn sáng chế sáng chế (Invention Patents) phản ánh R&D đột phá. |
| `pat_ut` | Giải pháp hữu ích xanh | Số thực (Float) | Số lượng đơn | WIPO / PATSTAT | Lượng đơn giải pháp hữu ích (Utility Patents) phản ánh sự bắt chước/thích nghi. |
| `ln_pat_tot` | Log của tổng sáng chế xanh | Số thực (Float) | Log(Số lượng) | WIPO / PATSTAT | Tính bằng công thức: $\ln(\text{pat\_tot} + 1)$ để xử lý các giá trị 0 song song với dạng logarit. |
| `ln_pat_inv` | Log của sáng chế đột phá | Số thực (Float) | Log(Số lượng) | WIPO / PATSTAT | Tính bằng công thức: $\ln(\text{pat\_inv} + 1)$. |
| `ln_pat_ut` | Log của giải pháp hữu ích | Số thực (Float) | Log(Số lượng) | WIPO / PATSTAT | Tính bằng công thức: $\ln(\text{pat\_ut} + 1)$. |

---

### 1.3. Các Biến độc lập chính (Independent Variables)
| Tên biến | Nhãn biến (Label) | Kiểu dữ liệu | Đơn vị | Nguồn dữ liệu | Cách xây dựng & Công thức |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `gb` | Giá trị Trái phiếu Xanh | Số thực (Float) | Triệu USD | Climate Bonds Initiative | Tổng giá trị phát hành trái phiếu xanh hàng năm của quốc gia. |
| `ln_gb` | Log giá trị Trái phiếu Xanh | Số thực (Float) | Log(USD) | CBI | Tính bằng công thức: $\ln(\text{gb} + 1)$ để nén phân phối lệch phải. |
| `cf` | Dòng vốn viện trợ khí hậu | Số thực (Float) | Triệu USD | OECD DAC | Tổng giải ngân hàng năm của các khoản ODA & OOF khí hậu (Mitigation + Adaptation). |
| `ln_cf` | Log dòng vốn viện trợ khí hậu | Số thực (Float) | Log(USD) | OECD DAC | Tính bằng công thức: $\ln(\text{cf} + 1)$. Dùng cho robustness check. |

---

### 1.4. Các Biến điều tiết và Biến ngưỡng (Moderator & Threshold Variables)
| Tên biến | Nhãn biến (Label) | Kiểu dữ liệu | Đơn vị | Nguồn dữ liệu | Cách xây dựng & Công thức |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `wgi_rq` | Chất lượng quy định | Số thực (Float) | Điểm số | World Bank WGI | Điểm số ước lượng về Regulatory Quality, chạy từ -2.5 (yếu nhất) đến 2.5 (mạnh nhất). |
| `wgi_rl` | Thượng tôn pháp luật | Số thực (Float) | Điểm số | World Bank WGI | Điểm số ước lượng về Rule of Law, chạy từ -2.5 đến 2.5. |
| `inst` | Chất lượng Thể chế | Số thực (Float) | Điểm số | Tự tính | Trung bình cộng của hai chỉ số thể chế: $\text{inst}_{it} = \frac{\text{wgi\_rq}_{it} + \text{wgi\_rl}_{it}}{2}$. |
| `fd` | Chỉ số phát triển tài chính | Số thực (Float) | Chỉ số | IMF FD Database | Chỉ số phát triển tài chính tổng hợp của IMF, chạy từ 0 (kém phát triển) đến 1 (phát triển sâu nhất). |
| `gb_x_inst` | Tương tác Trái phiếu $\times$ Thể chế | Số thực (Float) | Tích số | Tự tính | Số hạng tương tác: $\text{ln\_gb}_{it} \times \text{inst}_{it}$. Đo lường hiệu ứng bổ trợ tương tác. |
| `gb_x_fd` | Tương tác Trái phiếu $\times$ Tài chính | Số thực (Float) | Tích số | Tự tính | Số hạng tương tác: $\text{ln\_gb}_{it} \times \text{fd}_{it}$. |

---

### 1.5. Các Biến kiểm soát (Control Variables)
| Tên biến | Nhãn biến (Label) | Kiểu dữ liệu | Đơn vị | Nguồn dữ liệu | Cách xây dựng & Công thức |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `gdppc` | GDP bình quan đầu người | Số thực (Float) | USD thực tế | World Bank WDI | GDP bình quân đầu người theo sức mua tương đương (Constant 2017 international $). |
| `ln_gdppc` | Log GDP bình quân đầu người | Số thực (Float) | Log(USD) | WB WDI | Tính bằng công thức: $\ln(\text{gdppc})$. Kiểm soát hiệu ứng quy mô kinh tế. |
| `rd` | Chi tiêu R&D vĩ mô | Số thực (Float) | % GDP | World Bank WDI | Tổng chi tiêu cho R&D chia cho GDP của quốc gia. Năng lực hấp thụ công nghệ nội địa. |
| `trade` | Độ mở thương mại | Số thực (Float) | % GDP | World Bank WDI | Tính bằng công thức: $\frac{\text{Xuất khẩu} + \text{Nhập khẩu}}{\text{GDP}} \times 100$. |
| `fdi` | Dòng vốn FDI ròng | Số thực (Float) | % GDP | World Bank WDI | Dòng vốn đầu tư trực tiếp nước ngoài ròng chia cho GDP. |
| `eps` | Chỉ số chính sách môi trường | Số thực (Float) | Điểm số | Yale EPI | Sử dụng chỉ số thành phần "Climate Change & Policy" của Yale EPI, chạy từ 0 đến 100. |

---

## 2. Thống kê Mô tả Dự kiến (Expected Descriptive Statistics Template)

Đây là khung cấu trúc bảng thống kê mô tả mà R hoặc Stata sẽ kết xuất sau khi chạy master script:

```stata
    Variable |        Obs        Mean    Std. Dev.         Min         Max
-------------+---------------------------------------------------------
 pat_tot_raw |        525      245.30      312.40            0        2450
     pat_inv |        525      110.15      185.30            0        1240
      pat_ut |        525      135.15      167.20            0        1320
          gb |        525      450.20      890.50            0        8500
          cf |        525      310.40      420.30            0        3200
-------------+---------------------------------------------------------
        inst |        525       -0.12        0.65        -1.85        1.24
          fd |        525        0.34        0.18         0.08        0.82
    ln_gdppc |        525        9.12        0.75         7.24       10.85
          rd |        525        0.85        0.62         0.05        3.12
       trade |        525       68.45       34.12        12.15      185.40
         fdi |        525        3.15        2.45        -1.85       15.12
         eps |        525       42.15       12.35        15.40       82.10
```

# Kế hoạch Dữ liệu: Tài chính Xanh và Hướng dịch chuyển của Tiến bộ Công nghệ hướng tới Đổi mới Sáng tạo Carbon thấp ở các Thị trường Mới nổi

> **Dự án:** Global Green Growth (Tăng trưởng Xanh Toàn cầu)  
> **Giai đoạn:** 3/6 (Dữ liệu - Data Plan)  
> **Trạng thái:** ✅ Thiết lập thành công  
> **Ngôn ngữ:** Tiếng Việt (Vietnamese)

---

## 1. Yêu cầu Hệ thống Biến số (Data Requirements)

Để ước lượng các mô hình hồi quy bảng System GMM và Panel Threshold phi tuyến tính nhằm trả lời 3 câu hỏi nghiên cứu cốt lõi, bộ dữ liệu phân tích vĩ mô cấp quốc gia-năm được cấu trúc như sau:

| Tên biến | Ký hiệu | Định nghĩa kinh tế lượng | Vai trò | Đơn vị | Nguồn dữ liệu |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Patents (Total)** | `pat_tot` | Tổng số đơn đăng ký bằng sáng chế công nghệ xanh được nộp bởi cư dân trong nước và nước ngoài tại quốc gia tiếp nhận. Phân loại qua mã IPC Green Inventory của WIPO. | Biến phụ thuộc | Đơn vị đơn | **WIPO IP Statistics Data Center / PATSTAT** |
| **Invention Patents** | `pat_inv` | Số lượng đơn đăng ký bằng sáng chế sáng chế xanh (đại diện cho công nghệ đột phá tại biên giới công nghệ). | Biến phụ thuộc | Đơn vị đơn | **WIPO IP Statistics Data Center / PATSTAT** |
| **Utility Patents** | `pat_ut` | Số lượng đơn giải pháp hữu ích xanh (đo lường các cải tiến nhỏ mang tính thích nghi và nội địa hóa công nghệ). | Biến phụ thuộc | Đơn vị đơn | **WIPO / PATSTAT** |
| **Green Bonds** | `gb` | Quy mô phát hành trái phiếu xanh hàng năm của quốc gia (đối tượng công cộng và tư nhân). | Biến độc lập chính | Triệu USD | **Climate Bonds Initiative (CBI) Data Center** |
| **Climate Finance** | `cf` | Tổng dòng vốn tài chính phát triển liên quan đến khí hậu đổ vào quốc gia (bao gồm ODA và OOF từ các nhà tài trợ đa phương và song phương). | Biến độc lập phụ (Robustness check) | Triệu USD | **OECD DAC Climate-related Development Finance Database** |
| **Institutional Quality** | `inst` | Chất lượng thể chế vĩ mô, được tính bằng trung bình cộng hai chỉ số: Regulatory Quality (Chất lượng quy định) và Rule of Law (Thượng tôn pháp luật). | Biến điều tiết / Biến ngưỡng | Chỉ số (-2.5 đến 2.5) | **World Bank Worldwide Governance Indicators (WGI)** |
| **Financial Depth** | `fd` | Mức độ phát triển và chiều sâu của thị trường tài chính và các định chế tài chính nội địa. | Biến điều tiết / Biến ngưỡng | Chỉ số (0 đến 1) | **IMF Financial Development Database** |
| **GDP per capita** | `gdppc` | GDP bình quân đầu người theo sức mua tương đương (PPP) để kiểm soát trình độ phát triển kinh tế. | Biến kiểm soát | USD thực tế (Constant 2017 international $) | **World Bank WDI** (Mã: `NY.GDP.PCAP.PP.KD`) |
| **R&D % GDP** | `rd` | Tổng chi tiêu cho Nghiên cứu và Phát triển dưới dạng tỷ lệ phần trăm của GDP, đo lường năng lực hấp thụ tri thức nội địa. | Biến kiểm soát | % GDP | **World Bank WDI** (Mã: `GB.XPD.RSDV.GD.ZS`) |
| **Trade Openness** | `trade` | Tổng kim ngạch xuất nhập khẩu hàng hóa và dịch vụ chia cho GDP, đo lường mức độ hội nhập thương mại toàn cầu. | Biến kiểm soát | % GDP | **World Bank WDI** (Mã: `NE.TRD.GNFS.ZS`) |
| **FDI Inflow** | `fdi` | Dòng vốn đầu tư trực tiếp nước ngoài ròng đổ vào quốc gia dưới dạng tỷ lệ phần trăm của GDP. | Biến kiểm soát | % GDP | **World Bank WDI** (Mã: `BX.KLT.DINV.WD.GD.ZS`) |
| **Environmental Policy**| `eps` | Mức độ nghiêm ngặt và hiệu năng của quy định chính sách môi trường quốc gia. | Biến kiểm soát | Chỉ số (0 đến 100) | **Yale Environmental Performance Index (EPI)** (Chỉ số Climate Change & Policy) |

---

## 2. Nguồn dữ liệu & Hướng dẫn tải về (Data Sources)

| Nguồn dữ liệu | Đường dẫn tải về (Access URL / API) | Định dạng | Phạm vi bao phủ | Hướng dẫn thu thập dữ liệu thô |
| :--- | :--- | :--- | :--- | :--- |
| **WIPO IP Statistics** | [WIPO IP Statistics Data Center](https://www3.wipo.int/ipstats/) | CSV / Excel | Toàn cầu | Chọn mục "Patent applications by IPC class" $\rightarrow$ Chọn mã công nghệ xanh WIPO IPC Green Inventory (ví dụ: Năng lượng tái tạo Y02B, bảo tồn năng lượng Y02T...) $\rightarrow$ Trích xuất bảng dữ liệu cấp quốc gia-năm. |
| **Climate Bonds Initiative** | [Climate Bonds Initiative Interactive Data](https://www.climatebonds.net/cbi_data) | Excel | Toàn cầu | Đăng ký tài khoản học thuật tại CBI Portal $\rightarrow$ Tải xuống tệp tin lịch sử phát hành trái phiếu xanh cấp quốc gia theo năm ("Green Bond Database"). |
| **OECD DAC** | [OECD.Stat - Climate Development Finance](https://stats.oecd.org/) | CSV / API | Các nước nhận viện trợ | Chọn "Development" $\rightarrow$ "Creditor Reporting System" $\rightarrow$ Lọc theo chỉ số "Climate Change Mitigation" và "Climate Change Adaptation" $\rightarrow$ Xuất dữ liệu dòng tiền thực tế giải ngân (Disbursements) cấp quốc gia-năm. |
| **World Bank WGI** | [Worldwide Governance Indicators Portal](https://databank.worldbank.org/source/worldwide-governance-indicators) | API / Excel | 200+ quốc gia | Sử dụng thư viện `wbopendata` của Stata để tải trực tiếp các mã biến: `PV.EST` (Rule of Law) và `RQ.EST` (Regulatory Quality). |
| **IMF FD Database** | [IMF Financial Development Index Database](https://data.imf.org/?sk=F803C3EE-A030-497C-A58D-41D17A69155D) | Excel / CSV | Toàn cầu | Tải xuống tệp tin Excel chứa chỉ số phát hành lịch sử của IMF (`FD Index`). |
| **World Bank WDI** | [World Development Indicators Portal](https://databank.worldbank.org/source/world-development-indicators) | Stata API | Toàn cầu | Sử dụng lệnh Stata: `wbopendata, indicator(NY.GDP.PCAP.PP.KD; GB.XPD.RSDV.GD.ZS; NE.TRD.GNFS.ZS; BX.KLT.DINV.WD.GD.ZS) clear`. |
| **Yale EPI** | [Yale Environmental Performance Index Downloads](https://epi.yale.edu/downloads) | Excel / CSV | Toàn cầu | Tải tệp dữ liệu lịch sử các chỉ số thành phần EPI vĩ mô hàng năm. |

---

## 3. Quy trình Tích hợp Dữ liệu (Data Pipeline)

Quy trình xử lý dữ liệu được thiết kế khép kín và tự động hóa qua hệ thống các tệp tin script R (`.R` files) trong thư mục `code/`:

```
Dữ liệu Thô (data/raw/) [Bất di bất dịch - Chỉ đọc]
  │
  ├── wipo_patents_raw.csv
  ├── cbi_green_bonds_raw.xlsx
  ├── oecd_climate_aid_raw.csv
  ├── imf_financial_dev_raw.xlsx
  └── yale_epi_raw.csv
  │
  ▼
[ 01_data_clean.R ] -> Import từng tệp thô, đổi tên chuẩn, lọc quan sát khuyết, lưu (.rds)
  │
  ▼
Dữ liệu Đã làm sạch (data/clean/)
  │
  ├── patents_clean.rds
  ├── green_bonds_clean.rds
  ├── climate_aid_clean.rds
  ├── wgi_clean.rds
  ├── yale_epi_clean.rds
  ├── imf_fd_clean.rds
  └── wdi_clean.rds
  │
  ▼
[ 02_merge.R ] -> Khớp nối (dplyr full_join) bằng khóa chính [iso3] và [year]
  │
  ▼
Bộ dữ liệu Tích hợp (data/clean/merged_unprocessed.rds)
  │
  ▼
[ 03_create_variables.R ] -> Tạo biến logarit, tính trễ (lag), tính biến tương tác nhân (gb * inst)
  │
  ▼
Bộ dữ liệu trung gian (data/clean/analysis_vars.rds)
  │
  ▼
[ 04_sample_selection.R ] -> Lọc mẫu 25 thị trường mới nổi (EMs), Winsorize trị ngoại lai ở 1% và 99%
  │
  ▼
[ BỘ DỮ LIỆU PHÂN TÍCH CUỐI CÙNG ] -> data/final/analysis_green_finance.rds, .dta & .csv
```

---

## 4. Phạm vi Nghiên cứu & Chọn mẫu (Scope & Sample Selection)

*   **Đơn vị quan sát (Unit of Observation):** Cấp Quốc gia - Năm (Country-Year).
*   **Cấu trúc dữ liệu:** Dữ liệu bảng không cân đối (Unbalanced Panel).
*   **Phạm vi thời gian:** Giai đoạn 2010–2024 (15 năm - thời kỳ hoạt động mạnh mẽ nhất của thị trường tài chính xanh toàn cầu).
*   **Phạm vi không gian (Mẫu nghiên cứu):** 35 Quốc gia thuộc nhóm Thị trường Mới nổi lớn ( Emerging Markets) dựa trên phân loại của MSCI và IMF:
    *   *Châu Á:* Việt Nam, Indonesia, Thái Lan, Malaysia, Philippines, Ấn Độ, Trung Quốc, Hàn Quốc, Pakistan.
    *   *Châu Mỹ Latinh:* Brazil, Mexico, Chile, Colombia, Peru, Argentina.
    *   *Châu Âu & Trung Đông:* Thổ Nhĩ Kỳ, Ba Lan, Romania, Hy Lạp, Hungary, Cộng hòa Séc, Ả Rập Xê Út, UAE, Nam Phi, Ai Cập.
*   **Tiêu chí loại trừ mẫu (Exclusion Criteria):**
    *   Loại bỏ các quốc gia có tỷ lệ dữ liệu khuyết về bằng sáng chế xanh hoặc quy mô GDP vượt quá 30% tổng số năm quan sát.
    *   Loại bỏ các vùng lãnh thổ/thiên đường thuế có dòng vốn FDI dị biệt không phản ánh năng lực sản xuất thực tế.

---

## 5. Quy chuẩn Tái tạo kết quả (Reproducibility & Quality Control)

1.  **Tính nguyên bản của Dữ liệu Thô:** Tuyệt đối không thực hiện bất kỳ thao tác thủ công nào (như xóa dòng, đổi tên cột trực tiếp bằng Excel) trên các tệp tin trong thư mục `data/raw/`.
2.  **Khử trị ngoại lai (Outliers Handling):** Sử dụng hàm winsorize tự thiết kế trong R để xử lý các giá trị cực biên của các biến tài chính xanh và biến vĩ mô ở phân vị 1% và 99% để triệt tiêu ảnh hưởng của các cú sốc vĩ mô ngoài tầm kiểm soát.
3.  **Mã hóa Trị khuyết (Missing Values):** Mọi sentinel value của dữ liệu thô (ví dụ `-999`) sẽ được chuyển nhất quán về định dạng khuyết hệ thống của R (`NA`).
4.  **Tái tạo bằng Master Script:** Chỉ cần chạy lệnh `Rscript code/00_master.R` trong terminal, toàn bộ pipeline từ tiền xử lý dữ liệu thô đến việc tạo ra tập tin phân tích cuối cùng (`.rds` và `.dta`) sẽ tự động thực thi và đồng bộ hóa.

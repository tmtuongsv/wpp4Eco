# Báo cáo Khảo sát Ngách: Ảnh hưởng của Tiền số lên Thị trường Chứng khoán

## 1. Bản đồ Chiến trường
- Mức độ cạnh tranh: **Đại dương Đỏ** cho các nghiên cứu mô tả/tương quan (GARCH, VAR); **Đại dương Xanh** cho các nghiên cứu nhận dạng nhân quả (causal identification) và phân tích cơ chế.
- Xu hướng: **Đang lên**. Sự quan tâm tăng vọt sau khi các quỹ ETF crypto được phê duyệt và các cú sốc thị trường thời COVID-19.
- Hiện diện trên tạp chí top-5 gần đây: **Có**. QJE (2024), JEL (2022), JEP (2015). Tuy nhiên, hầu hết các nghiên cứu thực nghiệm nằm ở các tạp chí Tài chính hàng đầu (JBF, JF, RFS).
- Các nhóm/tác giả chủ chốt: 
    - Shaen Corbet (Dublin City Univ)
    - Elie Bouri (Holy Spirit Univ of Kaslik)
    - Larisa Yarovaya (Univ of Southampton)
    - Andrew Urquhart (ICMA Centre)
    - Douglas Cumming (Florida Atlantic Univ) - Chuyên về Pháp lý/Quy định.

## 2. Đánh giá Chiến lược Nhận dạng
- Câu hỏi nhân quả cốt lõi: Biến động ở thị trường tiền số có tác động lây lan (contagion) đến sự ổn định của thị trường chứng khoán không?
- Nguồn gốc nội sinh: **Tính đồng thời** (các cú sốc vĩ mô ảnh hưởng đến cả hai) và **Sai số do biến bị bỏ sót** (tâm lý nhà đầu tư, cú sốc thanh khoản).
- Chiến lược khả thi: 
    - **Nghiên cứu Sự kiện (Event Study):** Sử dụng các lệnh cấm quy định (VD: Trung Quốc 2021) hoặc sự sụp đổ của các sàn lớn (FTX).
    - **Biến công cụ (IV):** Sử dụng sự chú ý của internet (Google Trends) hoặc các cú sốc giao thức kỹ thuật (sự kiện Halving).
    - **Thực nghiệm Tự nhiên:** Việc El Salvador chấp nhận Bitcoin làm tiền tệ hợp pháp so với các nền kinh tế lân cận.
    - **Nhận dạng Tần suất cao:** Sử dụng dữ liệu cấp mili giây để xem thị trường nào phản ứng trước với tin tức.
- Dữ liệu cần: 
    - Crypto: CoinMarketCap API, CryptoCompare, Binance Public Data.
    - Chứng khoán: Yahoo Finance, WRDS (CRSP/Compustat), MSCI World Index.
- Kết luận: **🟢 Rõ ràng**. Việc vượt ra ngoài mô hình GARCH đơn giản để chuyển sang phân tích nhân quả dựa trên sự kiện có tiềm năng công bố rất cao.

## 3. Khả thi về Dữ liệu
- Nguồn dữ liệu chính: CoinMarketCap (Giá lịch sử), Yahoo Finance (Chỉ số chứng khoán).
- Công khai: **Có**. Hầu hết dữ liệu miễn phí qua API hoặc các gói R/Python (như `tidyquant`, `crypto2`).
- Thời gian thu thập ước tính: **1 tuần**.
- Hạn chế dữ liệu chính: Thiếu công bố thông tin tập trung; hiện tượng "wash trading" trong crypto có thể làm sai lệch dữ liệu khối lượng.

## 4. Đánh giá Năng lực
- Phần mềm cần: **R** hoặc **Python** (ưu tiên để xử lý API và dữ liệu tần suất cao).
- Kỹ thuật kinh tế lượng cần nắm: Phương pháp Event Study, VAR-Spillover (Diebold-Yilmaz), IV-2SLS.
- Thời gian ước tính: **3-4 tuần**.
- Mức độ khả thi: **Cao**.

## 5. Rủi ro Xuất bản
- Khả năng "low-hanging fruit": **Không**. Các bài báo tương quan đơn giản hiện bị các tạp chí tốt từ chối.
- Tạp chí mục tiêu: 
    - *Journal of Banking and Finance* (JBF)
    - *International Review of Financial Analysis* (IRFA)
    - *Finance Research Letters* (FRL - cho các bài note ngắn, impact cao)
    - *Economics Letters*
- Timeline thực tế đến nộp bài: **4-6 tháng**.

## 6. Key Papers (5-7 bài nền tảng)
1. **Trust at Scale: The Economic Limits of Cryptocurrencies and Blockchains** — Budish (2024), *Quarterly Journal of Economics*.
   Vai trò: **Lý thuyết/Nền tảng**. Giải thích các ràng buộc kinh tế cơ bản của tiền số.
   Identification: Mô hình lý thuyết.
   PDF: [❌ Không có open-access — DOI: 10.1093/qje/qjad049]
2. **Cryptocurrencies as a financial asset: A systematic analysis** — Corbet et al. (2018), *International Review of Financial Analysis*.
   Vai trò: **Tổng quan/Nền tảng**. Cái nhìn toàn diện về liên kết crypto-chứng khoán.
   Identification: Generalized Variance Decomposition (GVD).
   PDF: [✅ Đã tải: 2018_Corbet_Systematic.pdf]
3. **On the hedge and safe haven properties of Bitcoin: Is it really more than a diversifier?** — Bouri et al. (2017), *Finance Research Letters*.
   Vai trò: **Nền tảng**. Xác lập cuộc tranh luận về "Hầm trú ẩn an toàn" (Safe Haven).
   Identification: DCC-GARCH.
   PDF: [✅ Đã tải: 2017_Bouri_SafeHaven.pdf]
4. **Are cryptocurrencies a safe haven for equity markets? An international perspective** — Liu (2019), *International Review of Financial Analysis*.
   Vai trò: **Phương pháp/Thực nghiệm**. Sử dụng mô hình Copula để kiểm tra phụ thuộc đuôi.
   Identification: Copula-GARCH.
   PDF: [✅ Đã tải: 2019_Liu_International.pdf]
5. **The impact of Bitcoin futures on the cryptocurrency market** — Corbet et al. (2018), *Cumberland*.
   Vai trò: **Event Study**. Phân tích việc đưa vào các sản phẩm phái sinh có quản lý.
   Identification: Nghiên cứu sự kiện.
   PDF: [✅ Đã tải: 2018_Corbet_Futures.pdf]

## 7. Khuyến nghị
- **GO** — Tập trung vào **Tác động Nhân quả** thông qua **Cú sốc Chính sách** hoặc **Phê duyệt ETF**. Tránh các nghiên cứu tương quan đơn thuần.
- Rủi ro chính: Thị trường rất nhiễu; việc tìm kiếm một cú sốc "sạch" (clean shock) là thách thức lớn.
- Bước tiếp theo gợi ý: Sử dụng lệnh `/gap_map` để phân tích 3 bản PDF đã tải và tìm ngách cụ thể trong giai đoạn "thể chế hóa" (institutionalization).

## 8. Tài liệu đã lưu
- 📁 Thư mục chủ đề: `research/crypto-stock-influence/`
- 📄 Báo cáo: `reports/scout_niche_check_v.md`
- 📥 PDF đã tải: [Xem thư mục `pdf/`]
- 📚 Tham chiếu đã thêm vào: `references.bib`

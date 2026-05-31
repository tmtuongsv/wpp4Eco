# Báo cáo Bản đồ Lỗ hổng: Tính trung lập của CBDC & Hệ thống Ngân hàng

## Giải phẫu từng Key Paper

### Paper 1: Fernández-Villaverde et al. (2024), "Central Bank Digital Currency: Central Banking for All?"
- **Câu hỏi nghiên cứu:** Liệu việc áp dụng CBDC có dẫn đến việc ngân hàng trung ương độc quyền huy động tiền gửi không, và điều gì xảy ra với chức năng chuyển đổi kỳ hạn (maturity transformation)?
- **Identification:** Mô hình lý thuyết DSGE mang phong cách Diamond-Dybvig. Giả thuyết then chốt: Ngân hàng trung ương không thể trực tiếp đầu tư vào các dự án dài hạn mà phụ thuộc vào các ngân hàng đầu tư.
- **Dữ liệu:** Khung lý thuyết khái niệm.
- **Kết quả chính:** "Kết quả tương đương" (Equivalence Result) được giữ vững trong thời kỳ bình thường. Tuy nhiên, trong thời kỳ hoảng loạn, hợp đồng cứng nhắc của CBDC giúp ngăn chặn hiện tượng rút tiền hàng loạt (bank run). Do đó, CBDC trở thành kênh độc quyền tiền gửi, thu hút toàn bộ dòng tiền từ các ngân hàng thương mại và đe dọa trực tiếp chức năng chuyển đổi kỳ hạn.
- **Hạn chế/Hướng tương lai được nêu:** Những trở ngại thực tế (ví dụ: cạnh tranh không hoàn hảo, các loại hình ngân hàng không đồng nhất) có thể phá vỡ kết quả tương đương này. Cần có các bằng chứng thực nghiệm để kiểm chứng cơ chế dòng tiền gửi tháo chạy.

### Paper 2: Ahnert et al. (2024), "Digital Currencies and Bank Platform Competition"
- **Câu hỏi nghiên cứu:** CBDC thay đổi sức mạnh thị trường của ngân hàng và việc cung cấp dịch vụ tài chính như thế nào?
- **Identification:** Mô hình tổ chức ngành công nghiệp về ngân hàng sử dụng nền tảng hai chiều. Giả thuyết then chốt: Ngân hàng cung cấp các giá trị hiệp lực không thể quan sát được giữa dịch vụ nhận tiền gửi và cho vay.
- **Dữ liệu:** Khung lý thuyết khái niệm.
- **Kết quả chính:** CBDC làm giảm sức mạnh thị trường của các ngân hàng, buộc họ phải tăng lãi suất tiền gửi. Tuy nhiên, điều này cũng làm giảm động lực đầu tư vào chất lượng nền tảng dịch vụ của ngân hàng, cuối cùng có thể làm giảm nguồn cung tín dụng và cản trở phổ cập tài chính (financial inclusion).
- **Hạn chế/Hướng tương lai được nêu:** Có thể nghiên cứu thêm để xem những động lực này khác biệt như thế nào ở các thị trường mới nổi, nơi chất lượng nền tảng ngân hàng và mức độ phổ cập tài chính ban đầu còn thấp.

### Paper 3: Niepelt (2024), "CBDC and Banks"
- **Câu hỏi nghiên cứu:** Hậu quả kinh tế vĩ mô của việc phát hành CBDC bán lẻ trong hệ thống tiền tệ dự trữ phân tầng là gì?
- **Identification:** Mô hình cân bằng tổng thể kinh tế vĩ mô. Giả thuyết then chốt: Ngân hàng trung ương có thể tái chế (recycle) dòng vốn chạy vào CBDC trả ngược lại cho các ngân hàng thương mại thông qua tài trợ bán buôn mà không gặp rào cản nào.
- **Dữ liệu:** Khung lý thuyết / Các mô hình vĩ mô được điều chuẩn.
- **Kết quả chính:** Việc thay thế tiền gửi ngân hàng bằng CBDC có thể là hoàn toàn trung lập (neutral) đối với tín dụng và đầu tư nếu quá trình tái tài trợ này không gặp ma sát (hay còn gọi là "Tương đương vĩ mô").
- **Hạn chế/Hướng tương lai được nêu:** Mô hình đã loại bỏ những rào cản về kinh tế chính trị hoặc trần tài sản thế chấp—những thứ có thể cản trở việc ngân hàng trung ương đóng vai trò như một người cho vay bán buôn khổng lồ.

## Phân tích So sánh
- **Thách thức identification chung:** Cả ba bài báo này đều mang nặng tính lý thuyết và phụ thuộc vào những giả định rất mạnh (ví dụ: cấp vốn bán buôn không có ma sát, hay hành vi hợp lý tuyệt đối trong những lúc hoảng loạn).
- **Kết quả mâu thuẫn:** Trong khi Niepelt gợi ý về tính trung lập thông qua kênh phân phối lại thanh khoản của ngân hàng trung ương, thì Fernández-Villaverde và Ahnert lại nhấn mạnh những rủi ro nghiêm trọng đối với chức năng chuyển đổi kỳ hạn và chất lượng nền tảng—những yếu tố làm phá vỡ sự trung lập này.
- **Chiều kích chưa được khám phá:** Bằng chứng thực nghiệm về phản ứng thực tế của các ngân hàng khi những đợt thí điểm CBDC diễn ra. Nhóm ngân hàng có tăng lãi suất tiền gửi ngay lập tức không? Tín dụng có bị thắt chặt trên bình diện chung không, hay chỉ ở một số loại hình ngân hàng nhất định?

## Các Lỗ hổng Phát hiện

### 🟢 Gap 1: Tác động của Thí điểm CBDC lên Lãi suất Tiền gửi Ngân hàng — [Loại: Mở rộng Thực nghiệm]
- **Mô tả:** Kiểm định dự đoán lý thuyết của Ahnert et al. rằng việc tung ra CBDC buộc các ngân hàng phải tăng lãi suất tiền gửi để giữ được nguồn vốn.
- **Tại sao tồn tại:** Do trước đây thiếu hụt dữ liệu. Hiện nay, các đợt triển khai thí điểm xen kẽ của e-CNY (Trung Quốc) hay Digital Rupee (Ấn Độ) tạo ra môi trường thử nghiệm tự nhiên tuyệt vời.
- **Con đường identification:** Mô hình Difference-in-Differences (DiD) so le tận dụng thời điểm các thành phố công bố tham gia thí điểm.
- **Dữ liệu cần:** Lãi suất tiền gửi hàng tháng cấp chi nhánh ngân hàng và dòng thời gian triển khai của các thành phố thí điểm.
- **Giá trị nếu giải quyết:** Cung cấp phép thử thực nghiệm đầu tiên về kênh cạnh tranh ngân hàng do CBDC tạo ra.
- **Kỹ năng cần:** Kinh tế lượng Panel DiD, kỹ năng web scraping để lấy dữ liệu lãi suất quá khứ.

### 🟡 Gap 2: Hiệu ứng Phi trung gian hóa Không đồng nhất — [Loại: Tính Không đồng nhất / Heterogeneity]
- **Mô tả:** Liệu các ngân hàng quy mô nhỏ ở địa phương có phải gánh lường lượng tiền gửi dịch chuyển và thắt chặt tín dụng nhiều hơn so với các ngân hàng thương mại quốc doanh lớn khi CBDC được áp dụng hay không?
- **Tại sao tồn tại:** Các mô hình lý thuyết (chẳng hạn của Fernández-Villaverde) coi toàn hệ thống ngân hàng là đồng nhất. Thực tế, ngân hàng lớn có thể vẫn là trung gian tốt cho CBDC, trong khi các nhà băng nhỏ lại chịu thiệt thòi.
- **Con đường identification:** Phương pháp Triple-Differences (DiD-trong-DiD) so sánh giữa các thành phố có và không có thí điểm, tương tác với quy mô/loại hình ngân hàng.
- **Dữ liệu cần:** Dữ liệu bảng cân đối kế toán cấp ngân hàng, phân loại theo ngân hàng thương mại và ngân hàng nông thôn tại nước thí điểm (vd: cơ sở dữ liệu Wind cho TQ).
- **Giá trị nếu giải quyết:** Giá trị tham mưu chính sách rất lớn để ngân hàng trung ương thiết kế cấu trúc phân tầng (tiering) và các mức hạn mức giữ CBDC.
- **Kỹ năng cần:** Kinh tế lượng Panel Data nâng cao, phân tích bảng cân đối kế toán ngân hàng.

### 🔴 Gap 3: Kiểm định Ràng buộc Tái chế Nguồn vốn của Ngân hàng Trung ương — [Loại: Cơ chế / Mechanism]
- **Mô tả:** Thử nghiệm thực nghiệm khái niệm "Tương đương" của Niepelt thông qua việc đo lường xem liệu ngân hàng trung ương có thực sự gia tăng hoạt động cho vay bán buôn để bù đắp sự chấp nhận CBDC bán lẻ hay không.
- **Tại sao tồn tại:** Rất khó để quan sát được các kênh định tuyến dòng vốn trực tiếp trong hệ thống CBDC tổng thể nếu không có dữ liệu vi mô từ ngân hàng trung ương.
- **Con đường identification:** Mô hình Vector Tự hồi quy Cấu trúc (SVAR) dựa trên dữ liệu tần suất cao của bảng cân đối kế toán ngân hàng trung ương.
- **Dữ liệu cần:** Các nghiệp vụ thanh khoản hàng ngày của ngân hàng trung ương (ví dụ: MLF/SLF ở TQ) và thống kê phát hành CBDC.
- **Giá trị nếu giải quyết:** Có thể chứng minh hoặc phủ nhận hoàn toàn quan điểm cốt lõi về tính trung lập của CBDC.
- **Kỹ năng cần:** Kinh tế lượng vĩ mô phân tích chuỗi thời gian.

## Khuyến nghị
- **Gap ưu tiên:** **Gap #2 (🟡 Hiệu ứng Phi trung gian hóa Không đồng nhất)**. Đây là hướng rất dễ được công bố top vì giải quyết trực tiếp một nỗi sợ của giới làm chính sách (sự sụp đổ các nhà băng nhỏ) bằng số liệu thực tế, phá vỡ khối lý thuyết đang bão hòa.
- **Chiến lược identification đề xuất:** Staggered Difference-in-Differences (DiD so le) kết hợp với phân tích Tính không đồng nhất quy mô ngân hàng.

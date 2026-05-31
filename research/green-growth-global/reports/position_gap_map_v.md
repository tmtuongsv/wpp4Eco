# Báo cáo Bản đồ Lỗ hổng: Tăng trưởng Xanh Toàn cầu

## Giải phẫu từng Key Paper

### Paper 1: Aghion et al. (2016), JPE
- **Câu hỏi nghiên cứu:** Liệu chính sách môi trường (cụ thể là thuế carbon/nhiên liệu) có định hướng lại hoạt động R&D/đổi mới sáng tạo hướng tới công nghệ sạch trong ngành công nghiệp ô tô không, và tính phụ thuộc vào lộ trình lịch sử (path dependency) ảnh hưởng thế nào đến quá trình chuyển dịch này?
- **Identification:** Hồi quy số lượng bằng sáng chế sạch và bẩn theo giá nhiên liệu đã bao gồm thuế mà các doanh nghiệp phải đối mặt (được tính bằng cách trọng số hóa giá nhiên liệu quốc gia dựa trên mức độ tiếp xúc thị trường địa lý lịch sử của doanh nghiệp). Kiểm soát hiệu ứng cố định cấp doanh nghiệp, kho bằng sáng chế lịch sử của doanh nghiệp (để đo lường path dependency) và kho bằng sáng chế cấp quốc gia (để đo lường lan tỏa tri thức).
- **Dữ liệu:** Dữ liệu bảng cấp doanh nghiệp. Dữ liệu bằng sáng chế từ PATSTAT (hơn 80.000 bằng sáng chế của hơn 3.400 doanh nghiệp tại 80 quốc gia, giai đoạn 1965–2005) liên kết với Orbis cho dữ liệu tài chính và giá/thuế nhiên liệu cấp quốc gia.
- **Kết quả chính:** Đổi mới công nghệ sạch phản ứng rất mạnh mẽ với các động cơ thuế (giá nhiên liệu tăng 10% làm tăng bằng sáng chế sạch lên 10% và giảm bằng sáng chế bẩn đi 5%). Tính phụ thuộc vào lộ trình rất mạnh mẽ: các doanh nghiệp có lịch sử đổi mới công nghệ bẩn có xu hướng tiếp tục đổi mới công nghệ bẩn. Để vượt qua quán tính này đòi hỏi sự can thiệp chính sách rất lớn.
- **Hạn chế/Hướng tương lai được nêu:** Phụ thuộc vào giá nhiên liệu làm biến đại diện cho thuế carbon (có thể bị lẫn lộn với các yếu tố thị trường dầu mỏ phi chính sách); bằng sáng chế chỉ là biến đại diện và có thể bỏ sót các cải tiến quy trình phi sáng chế; nghiên cứu vi mô giới hạn trong một ngành duy nhất (ô tô).

### Paper 2: Calel & Dechezleprêtre (2016), REStat
- **Câu hỏi nghiên cứu:** Liệu Hệ thống Giao dịch Khí thải của Liên minh Châu Âu (EU ETS) có tác động nhân quả đến hoạt động đổi mới công nghệ carbon thấp ở cấp độ doanh nghiệp hay không?
- **Identification:** Difference-in-Differences kết hợp với Propensity Score Matching (PSM-DiD). Họ ghép cặp các cơ sở sản xuất chịu sự điều chỉnh của EU ETS với các cơ sở không bị điều chỉnh có đặc điểm cực kỳ tương đồng (dựa trên ngành, quốc gia và quy mô trước khi chính sách có hiệu lực) và so sánh lượng bằng sáng chế carbon thấp của họ sau năm 2005.
- **Dữ liệu:** Dữ liệu bảng cấp cơ sở/doanh nghiệp. Ghép cặp ~5.500 cơ sở thuộc EU ETS (đại diện cho hơn 3.000 doanh nghiệp) với ~5.500 cơ sở đối chứng không bị điều chỉnh (từ các ngành/quốc gia tương tự), sử dụng dữ liệu bằng sáng chế từ PATSTAT (1995–2009).
- **Kết quả chính:** EU ETS đã làm tăng đáng kể (khoảng 10%) hoạt động cấp bằng sáng chế carbon thấp ở các doanh nghiệp bị điều chỉnh, tương đương với khoảng 362 bằng sáng chế carbon thấp được tạo thêm. Đổi mới sáng tạo xanh này không hề chèn ép (crowd out) hoạt động đổi mới sáng tạo trong các lĩnh vực khác.
- **Hạn chế/Hướng tương lai được nêu:** Việc ghép cặp dựa trên các biến quan sát được, do đó các đặc điểm không quan sát được của doanh nghiệp vẫn có thể ảnh hưởng đến xu hướng sáng chế; nghiên cứu mới chỉ bao gồm các giai đoạn đầu của EU ETS (Giai đoạn I và đầu Giai đoạn II); bằng sáng chế là biến đại diện và có thể bỏ sót các cải tiến quy trình sạch được giữ bí mật thương mại.

### Paper 3: Dechezleprêtre, Perkins & Neumayer (2015), Research Policy
- **Câu hỏi nghiên cứu:** Các quy định môi trường ở quốc gia phát minh và quốc gia tiếp nhận ảnh hưởng như thế nào đến hoạt động chuyển giao/khuếch tán công nghệ xanh xuyên biên giới (cụ thể là bằng sáng chế ô tô)?
- **Identification:** Hồi quy dữ liệu bảng song phương cấp cặp quốc gia theo mô hình trọng lực (Gravity Model). Hồi quy số lượng bằng sáng chế ô tô xanh nộp bởi người nước ngoài từ nước $i$ sang nước $j$ theo mức độ nghiêm ngặt của chính sách môi trường (EPS) nước $j$, EPS nước $i$ và đặc biệt là "khoảng cách quy định" (regulatory distance - chênh lệch tuyệt đối giữa EPS hai nước).
- **Dữ liệu:** Dữ liệu bảng xuyên quốc gia của 28 nước (chủ yếu là OECD), giai đoạn 1992–2007. Dữ liệu chuyển giao bằng sáng chế từ PATSTAT, quy định môi trường được đo lường bằng tiêu chuẩn khí thải đối với ô tô.
- **Kết quả chính:** Chuyển giao công nghệ (dòng bằng sáng chế nhập khẩu) chủ yếu được thúc đẩy bởi "khoảng cách quy định". Một quốc gia có nhiều khả năng tiếp nhận bằng sáng chế từ các nhà phát minh có tiêu chuẩn quy định nội địa tương đồng ("gần") với tiêu chuẩn của mình. Mức độ nghiêm ngặt tuyệt đối của quy định có quan trọng, nhưng sự đồng bộ về tiêu chuẩn mới là yếu tố quyết định cho chuyển giao công nghệ xanh.
- **Hạn chế/Hướng tương lai được nêu:** Chủ yếu giới hạn ở các nước OECD có tiêu chuẩn chất lượng cao; việc nộp đơn sáng chế của người nước ngoài là biến đại diện cho chuyển giao (có thể phản ánh chiến lược bảo hộ pháp lý hơn là chuyển giao công nghệ thực tế); bỏ qua các lĩnh vực môi trường khác ngoài ngành ô tô.

---

## Phân tích So sánh
- **Thách thức identification chung:**
  1. *Tính nội sinh của chính sách (Policy Endogeneity):* Các quy định môi trường không được ban hành ngẫu nhiên. Chính phủ đưa ra các luật xanh dựa trên áp lực vận động hành lang, hiệu quả kinh tế và năng lực công nghệ xanh sẵn có, gây ra lỗi tự lựa chọn (self-selection bias).
  2. *Đo lường đổi mới sáng tạo xanh:* Cả ba nghiên cứu đều dựa vào dữ liệu bằng sáng chế (PATSTAT). Bằng sáng chế có tính chuẩn hóa cao nhưng chỉ phản ánh các phát minh đăng ký bảo hộ, bỏ qua cải tiến quy trình không đăng ký, thay đổi tổ chức hoặc tiếp nhận công nghệ không qua bằng sáng chế.
  3. *Sự chồng chéo của gói chính sách (Policy Bundling):* Các chính sách môi trường thường được triển khai theo gói (thuế carbon, hỗ trợ R&D và tiêu chuẩn kỹ thuật đi cùng nhau), làm cho việc bóc tách tác động nhân quả của một công cụ đơn lẻ trở nên cực kỳ khó khăn.
- **Kết quả mâu thuẫn:**
  - Trong khi Aghion et al. và Calel & Dechezleprêtre chỉ ra rằng quy định nội địa thúc đẩy đổi mới sáng tạo nội địa, Dechezleprêtre et al. nhấn mạnh rằng đối với khuếch tán công nghệ quốc tế, quy định trong nước là chưa đủ — sự tương đồng tiêu chuẩn với nước phát minh mới là mấu chốt.
- **Chiều kích chưa được khám phá:**
  - Cả ba nghiên cứu đều tập trung sâu sắc vào các nền kinh tế OECD. Động lực tăng trưởng xanh ở **các nước đang phát triển** — những nước chủ yếu dựa vào nhập khẩu công nghệ xanh hơn là tự tạo ra bằng sáng chế mới — hoàn toàn bị bỏ ngỏ. Cụ thể, khoảng cách quy định giữa các nước đang phát triển (ví dụ: ASEAN) và các nước phát minh công nghệ xanh lớn (OECD) ảnh hưởng như thế nào đến chuyển giao công nghệ xanh và tăng trưởng kinh tế xanh sau đó?

---

## Các Lỗ hổng Phát hiện

### 🟢 Gap 1: Chuyển giao công nghệ xanh ASEAN-OECD và Khoảng cách Quy định — [Loại: Mở rộng & Tính không đồng nhất (Extension & Heterogeneity)]
- **Mô tả:** Mở rộng nghiên cứu của Dechezleprêtre et al. (2015) sang bối cảnh các nước đang phát triển tại Đông Nam Á (ASEAN). Lỗ hổng này đánh giá xem khoảng cách quy định môi trường giữa các nước ASEAN và các nước phát minh công nghệ lớn thuộc OECD ảnh hưởng thế nào đến việc chuyển giao bằng sáng chế xanh song phương (non-resident filings) vào ASEAN.
- **Tại sao tồn tại:** Các nghiên cứu trước đây thiếu các chỉ số chính sách môi trường nhất quán cho các nước đang phát triển. Hiện nay, vấn đề này có thể được giải quyết bằng cách kết hợp cơ sở dữ liệu EPS mở rộng của OECD hoặc tự xây dựng chỉ số nghiêm ngặt dựa trên cơ sở dữ liệu "Climate Change Laws of the World" của Viện Nghiên cứu Grantham (LSE).
- **Con đường identification:** Hồi quy dữ liệu bảng song phương theo mô hình trọng lực sử dụng phương pháp Poisson Pseudo-Maximum Likelihood (PPML). Mô hình kiểm soát hiệu ứng cố định nước gửi-năm (origin-year FE), nước nhận-năm (destination-year FE) và cặp quốc gia (country-pair FE) để tách biệt tác động của khoảng cách quy định khỏi các cú sốc vĩ mô toàn cầu và đặc điểm quốc gia không quan sát được.
- **Dữ liệu cần:** Dữ liệu bằng sáng chế song phương từ WIPO/PATSTAT, chỉ số chính sách từ "Climate Change Laws of the World", và các biến vĩ mô từ Penn World Table.
- **Giá trị nếu giải quyết:** Cung cấp bằng chứng thực nghiệm rõ ràng về cách các nước đang phát triển có thể thu hút công nghệ sạch bằng cách đồng bộ hóa tiêu chuẩn kỹ thuật với các đối tác đổi mới sáng tạo lớn (khuếch tán công nghệ Bắc-Nam).
- **Kỹ năng cần:** Ước lượng mô hình trọng lực (PPML), xử lý dữ liệu bằng sáng chế quốc tế, xây dựng chỉ số chính sách.

### 🟡 Gap 2: FDI Xanh như một Kênh chuyển giao Công nghệ Sạch — [Loại: Cơ chế & Tính không đồng nhất (Mechanism & Heterogeneity)]
- **Mô tả:** Khảo sát liệu Đầu tư trực tiếp nước ngoài xanh (Greenfield FDI in clean sectors) có thực sự đóng vai trò là kênh dẫn chính giúp chuyển giao công nghệ sạch và lan tỏa năng suất xanh tại các nước đang phát triển hay không, và quy định môi trường trong nước điều tiết kênh truyền dẫn này như thế nào.
- **Tại sao tồn tại:** Hầu hết các nghiên cứu xử lý dòng vốn FDI như một thực thể đồng nhất và không phân biệt được dòng vốn "FDI xanh" chuyên biệt (ví dụ: năng lượng tái tạo, sản xuất xe điện) khỏi FDI chung. Đồng thời, cơ chế lan tỏa công nghệ của FDI xanh lên năng lực nội địa vẫn chưa được chứng minh rõ ràng do hạn chế dữ liệu.
- **Con đường identification:** Sử dụng thiết kế Biến công cụ (Instrumental Variables - IV) để giải quyết nội sinh của dòng FDI xanh. FDI xanh có thể được công cụ hóa bằng các hiệp định đầu tư song phương (BITs) lịch sử có điều khoản môi trường hoặc mức độ đồng thuận bỏ phiếu tại Đại hội đồng Liên Hợp Quốc (UNGA voting alignment).
- **Dữ liệu cần:** Dữ liệu dự án FDI xanh từ *fDi Markets* của Financial Times hoặc UNCTAD, bằng sáng chế xanh nội địa từ WIPO, và chỉ số năng suất xanh từ OECD.
- **Giá trị nếu giải quyết:** Hỗ trợ chính phủ thiết kế các chính sách ưu đãi FDI sạch có mục tiêu để thu hút công nghệ và tối đa hóa lan tỏa tri thức cho doanh nghiệp nội địa.
- **Kỹ năng cần:** Kinh tế lượng dữ liệu bảng IV/2SLS, làm sạch và xử lý dữ liệu vi mô FDI.

### 🔴 Gap 3: Đánh giá Tác động Lan tỏa của CBAM đến Năng lực Công nghệ Xanh của các Đối tác Thương mại — [Loại: Phương pháp & Cơ chế (Methodological & Mechanism)]
- **Mô tả:** Đánh giá tác động nhân quả của giai đoạn thí điểm Cơ chế Điều chỉnh Biên giới Carbon (CBAM) của EU (từ năm 2023) đến hoạt động đổi mới công nghệ xanh và nỗ lực giảm phát thải cấp doanh nghiệp ở các quốc gia đang phát triển xuất khẩu sang EU.
- **Tại sao tồn tại:** CBAM là một cú sốc chính sách hoàn toàn mới. Văn liệu hiện tại chủ yếu dựa vào các mô hình mô phỏng lý thuyết (CGE), để lại một khoảng trống thực nghiệm hoàn toàn về việc các doanh nghiệp xuất khẩu phản ứng thực tế thế nào thông qua đổi mới công nghệ.
- **Con đường identification:** Thiết kế Difference-in-Differences (DiD) so le hoặc Event Study. Nhóm xử lý (Treatment Group) gồm các doanh nghiệp/ngành ở các nước đang phát triển có tỷ trọng xuất khẩu cao sang EU trong các lĩnh vực chịu điều chỉnh của CBAM (thép, xi măng, nhôm, phân bón, điện, hydro). Nhóm đối chứng (Control Group) gồm các doanh nghiệp xuất khẩu các mặt hàng này sang thị trường phi EU hoặc các ngành không bị ảnh hưởng.
- **Dữ liệu cần:** Dữ liệu hải quan cấp doanh nghiệp kết hợp với dữ liệu bằng sáng chế xanh nội địa và báo cáo tài chính doanh nghiệp.
- **Giá trị nếu giải quyết:** Nghiên cứu thực nghiệm tiên phong đánh giá tác động lan tỏa toàn cầu của chính sách khí hậu đơn phương lên sự dịch chuyển công nghệ ở các nước đang phát triển, có cơ hội rất cao đăng trên các tạp chí top-tier (AER, JPE, JEEM).
- **Kỹ năng cần:** Kinh tế lượng DiD nâng cao với tác động điều trị không đồng nhất (Callaway & Sant’Anna), xử lý cơ sở dữ liệu vi mô hải quan và tài chính khổng lồ.

---

## Khuyến nghị
- **Gap ưu tiên:** **Gap 1 (Chuyển giao công nghệ xanh ASEAN-OECD và Khoảng cách Quy định)**
- **Lý do:** Đây là một chiến lược "Quick Win" cực kỳ khả thi. Hướng nghiên cứu này kế thừa trực tiếp khung lý thuyết và phương pháp mô hình trọng lực đã được khẳng định của Dechezleprêtre et al. (2015). Nguồn dữ liệu hoàn toàn công khai và có thể tiếp cận được, cho phép hoàn thành nghiên cứu trong vòng 3–4 tháng với khả năng công bố rất cao trên các tạp chí Q1 uy tín như *Energy Economics* hoặc *World Development*.
- **Chiến lược identification đề xuất:** Hồi quy bảng song phương theo mô hình trọng lực sử dụng phương pháp Poisson Pseudo-Maximum Likelihood (PPML) kiểm soát hiệu ứng cố định cặp quốc gia, nước nhận-năm và nước gửi-năm, nhằm đánh giá xem sự tương đồng tiêu chuẩn (khoảng cách quy định) giữa các nước ASEAN và các nước phát minh lớn thuộc OECD thúc đẩy dòng đơn đăng ký bằng sáng chế xanh như thế nào.

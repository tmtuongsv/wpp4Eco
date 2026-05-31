# Báo cáo Khảo sát Ngách: Tăng trưởng Xanh Toàn cầu (Global Green Growth)

## 1. Bản đồ Chiến trường
- **Mức độ cạnh tranh:** Đại dương Cam. Chủ đề tăng trưởng xanh, chính sách khí hậu và công nghệ sạch nhận được sự quan tâm rất lớn từ giới học thuật, đặc biệt là các nghiên cứu về Trung Quốc (ví dụ: EU ETS, chính sách Tín dụng xanh của Trung Quốc). Tuy nhiên, các phân tích nhân quả xuyên quốc gia tập trung vào chuyển giao công nghệ xanh và dòng vốn đầu tư phát triển bền vững ở các nước đang phát triển vẫn còn nhiều khoảng trống để khai thác.
- **Xu hướng:** Đang lên (Rising). Tăng trưởng xanh là trọng tâm cốt lõi của các cam kết toàn cầu như COP, Thỏa thuận Paris, Thỏa thuận Xanh châu Âu và Cơ chế điều chỉnh biên giới carbon (CBAM).
- **Hiện diện trên tạp chí top-5 gần đây:** Có, hiện diện rất mạnh mẽ trên các tạp chí hàng đầu như *American Economic Review* (2012), *Journal of Political Economy* (2016), *AEJ: Economic Policy* (2019). Rào cản để đăng bài trên các tạp chí top-5 này là cực kỳ cao và thường bị chi phối bởi các nhóm nghiên cứu lớn. Tuy nhiên, các tạp chí đầu ngành về kinh tế môi trường (*JEEM*, *JAERE*, *Energy Economics*, *Research Policy*) đang mở rộng cơ hội đăng bài cho các nghiên cứu có chiến lược nhận dạng sạch.
- **Các nhóm/tác giả chủ chốt:**
    - Daron Acemoglu (MIT), Philippe Aghion (Collège de France, LSE), David Hémous (University of Zurich) — Các nghiên cứu lý thuyết và thực nghiệm kinh điển về dịch chuyển công nghệ có định hướng (Directed Technical Change).
    - Antoine Dechezleprêtre (OECD, LSE), Eric Neumayer (LSE), Richard Perkins (LSE) — Nghiên cứu về đổi mới sáng tạo và khoảng cách quy định (Regulatory Distance).
    - Michael Greenstone (Chicago) — Nghiên cứu về tác động của quy định môi trường đến hiệu quả của các ngành công nghiệp.
    - Raphael Calel (Georgetown) — Đánh giá chính sách thực nghiệm (EU ETS).

## 2. Đánh giá Chiến lược Nhận dạng
- **Câu hỏi nhân quả cốt lõi:** Liệu các quy định môi trường quốc gia (ví dụ: thuế carbon, hệ thống trao đổi hạn ngạch phát thải, tiêu chuẩn môi trường) có thực sự thúc đẩy hoạt động chuyển giao công nghệ xanh xuyên quốc gia và tăng trưởng bền vững?
- **Nguồn gốc nội sinh (Endogeneity):**
    1. *Tương quan ngược (Reverse Causality):* Các quốc gia có tốc độ tăng trưởng xanh nhanh và năng lực thể chế mạnh mẽ thường có xu hướng ban hành các quy định môi trường nghiêm ngặt hơn.
    2. *Biến bị bỏ sót (Omitted Variable Bias):* Các cú sốc vĩ mô không quan sát được, xu hướng công nghệ quốc gia, hoặc biến động giá nhiên liệu hóa thạch toàn cầu có thể đồng thời ảnh hưởng đến cả quy định và tăng trưởng kinh tế.
- **Chiến lược khả thi:**
    - **Difference-in-Differences (DiD) / Staggered DiD:** Đánh giá tác động của việc ban hành chính sách cụ thể (ví dụ: EU ETS năm 2005, hoặc các chính sách thuế carbon quốc gia) bằng cách so sánh các doanh nghiệp/quốc gia chịu sự điều chỉnh với nhóm đối chứng được ghép cặp (matched control group).
    - **Synthetic Control Method (SCM):** Đánh giá tác động của chính sách ở cấp độ một quốc gia duy nhất (ví dụ: thuế carbon của Thụy Điển năm 1991) bằng cách tổng hợp một quốc gia đối chứng giả định từ các quốc gia không áp dụng chính sách.
    - **Biến công cụ (Instrumental Variables - IV):** Sử dụng các đặc điểm địa lý/khí tượng (ví dụ: tiềm năng năng lượng gió/mặt trời, điều kiện khí hậu tự nhiên) hoặc các cú sốc chính trị lịch sử làm biến công cụ ngoại sinh cho mức độ nghiêm ngặt của chính sách môi trường hoặc đầu tư xanh.
- **Dữ liệu cần:** Dữ liệu bảng (panel data) cấp quốc gia-ngành-năm về số lượng bằng sáng chế xanh, cường độ carbon của GDP, các biến kiểm soát vĩ mô và các chỉ số đo lường quy định môi trường.
- **Kết luận:** 🟢 GO (nhưng cần THẬN TRỌNG). Các mô hình hồi quy OLS bảng thông thường xuyên quốc gia chắc chắn sẽ bị bác bỏ do nội sinh nghiêm trọng. Tuy nhiên, việc áp dụng các thiết kế bán thực nghiệm (quasi-experimental designs) như DiD, SCM hoặc IV đối với các cú sốc quy định cụ thể mở ra một hướng đi rất rõ ràng và có khả năng công bố cao.

## 3. Khả thi về Dữ liệu
- **Nguồn dữ liệu chính:**
    1. **OECD Green Growth Indicators Database:** Cung cấp các chỉ số về năng suất xanh, mức độ nghiêm ngặt của chính sách môi trường (EPS), và các chỉ số công nghệ xanh.
    2. **WIPO IPC Green Inventory / PATSTAT:** Phục vụ cho việc nhận diện số lượng bằng sáng chế xanh và các giao dịch chuyển giao bằng sáng chế xuyên biên giới.
    3. **Penn World Table (PWT):** Cung cấp các biến kiểm soát vĩ mô tiêu chuẩn (GDP per capita, vốn vật chất, vốn con người, lực lượng lao động).
    4. **World Bank WDI:** Cung cấp dữ liệu phát thải khí nhà kính, dòng vốn FDI, và các chỉ số chất lượng thể chế.
- **Công khai:** Có. Các cơ sở dữ liệu của OECD, PWT và World Bank hoàn toàn mở. Dữ liệu bằng sáng chế có thể được trích xuất từ các nguồn mở như Google Patents, Espacenet hoặc WIPO Green.
- **Thời gian thu thập ước tính:** 2-3 tuần.
- **Hạn chế dữ liệu chính:** Chỉ số nghiêm ngặt của chính sách môi trường (EPS) chủ yếu giới hạn ở các nước OECD và một số nền kinh tế mới nổi lớn. Dữ liệu bằng sáng chế thường có độ trễ công bố 18 tháng và cần được xử lý làm sạch kỹ lưỡng để xác định luồng chuyển giao quốc tế.

## 4. Đánh giá Năng lực
- **Phần mềm cần:** R hoặc Stata (ưu tiên cho kinh tế lượng dữ liệu bảng và phân tích nhân quả). Python hữu ích cho việc cào và làm sạch các tập dữ liệu bằng sáng chế lớn.
- **Kỹ thuật kinh tế lượng cần nắm:**
    - Mô hình hiệu ứng cố định hai chiều (TWFE) và DiD so le (Staggered DiD - Callaway & Sant’Anna, 2021).
    - Phương pháp Kiểm soát Tổng hợp (Synthetic Control Method - SCM).
    - System GMM (cho dữ liệu bảng động khi các công cụ khác yếu).
    - Biến công cụ hai giai đoạn (2SLS).
- **Thời gian ước tính:** 4-6 tuần để xây dựng và chạy thử nghiệm các mô hình chính.
- **Mức độ khả thi:** Cao.

## 5. Rủi ro Xuất bản
- **Khả năng "low-hanging fruit":** Có, nếu tập trung vào một bối cảnh khu vực cụ thể (ví dụ: tác động của cơ chế CBAM lên các nước đang phát triển, hoặc vai trò của khoảng cách quy định trong khối ASEAN) thay vì chạy các mối tương quan toàn cầu chung chung.
- **Tạp chí mục tiêu:** *Energy Economics* (Q1), *Journal of Environmental Economics and Management (JEEM)* (Q1), *Research Policy* (Q1), *World Development* (Q1).
- **Timeline thực tế đến nộp bài:** 6-8 tháng.

## 6. Key Papers (6 bài nền tảng)
1. **Acemoglu et al. (2012), AER.** "The environment and directed technical change".
   - *Vai trò:* Lý thuyết nền tảng (Seminal Theoretical).
   - *Câu hỏi & Chiến lược:* Sự thay đổi công nghệ nội sinh ảnh hưởng như thế nào đến quá trình chuyển đổi sang công nghệ sạch? Sử dụng mô hình tăng trưởng nội sinh đa ngành.
   - *Điểm mạnh:* Cung cấp cơ sở kinh tế học lý thuyết vững chắc cho việc can thiệp chính sách kép (thuế carbon + hỗ trợ R&D xanh).
   - *Điểm yếu:* Hoàn toàn là lý thuyết; mô hình hóa ở mức độ cao; phụ thuộc nhiều vào các tham số (khả năng thay thế giữa đầu vào sạch và bẩn) rất khó ước lượng thực nghiệm.
   - *PDF:* [✅ Đã tải/Sẵn có qua NBER/MIT Working Paper](https://economics.mit.edu/sites/default/files/publications/The%20Environment%20and%20Directed%20Technical%20Change.pdf)

2. **Aghion et al. (2016), JPE.** "Carbon taxes, path dependency, and directed technical change: Evidence from the auto industry".
   - *Vai trò:* Thực nghiệm kinh điển (Empirical / Seminal).
   - *Câu hỏi & Chiến lược:* Liệu chính sách thuế carbon có định hướng lại hoạt động đổi mới sáng tạo trong ngành ô tô? Sử dụng dữ liệu bảng cấp doanh nghiệp về bằng sáng chế và hồi quy theo giá nhiên liệu (đại diện cho thuế carbon) cùng lịch sử đổi mới sáng tạo của doanh nghiệp.
   - *Điểm mạnh:* Đưa tính phụ thuộc vào lộ trình lịch sử (path dependency) trực tiếp vào mô hình thực nghiệm; sử dụng cơ sở dữ liệu bằng sáng chế toàn cầu khổng lồ (PATSTAT).
   - *Điểm yếu:* Sử dụng giá nhiên liệu làm biến đại diện cho chính sách, có thể bị lẫn lộn với các cú sốc dầu mỏ phi chính sách.
   - *PDF:* [✅ Đã tải/Sẵn có qua LSE/NBER](https://cep.lse.ac.uk/pubs/download/dp1171.pdf)

3. **Calel & Dechezleprêtre (2016), Review of Economics and Statistics.** "Environmental policy and directed technological change: evidence from the European carbon market".
   - *Vai trò:* Thực nghiệm & Phương pháp (Empirical / Methodology).
   - *Câu hỏi & Chiến lược:* Tác động nhân quả của hệ thống EU ETS đối với hoạt động cấp bằng sáng chế carbon thấp là gì? Kết hợp phương pháp Difference-in-Differences với Propensity Score Matching (PSM-DiD) ở cấp độ nhà máy/doanh nghiệp.
   - *Điểm mạnh:* Tạo ra nhóm đối chứng cực kỳ sạch thông qua kỹ thuật ghép cặp, tách biệt tác động của chính sách khỏi các xu hướng kinh tế vĩ mô chung.
   - *Điểm yếu:* Bằng sáng chế chỉ là một biến đại diện cho đổi mới sáng tạo, có thể bỏ sót các cải tiến quy trình được giữ bí mật thương mại.
   - *PDF:* [✅ Đã tải/Sẵn có qua LSE](https://cep.lse.ac.uk/pubs/download/dp1156.pdf)

4. **Andersson (2019), AEJ: Economic Policy.** "Carbon taxes and CO2 emissions: Sweden as a Case Study".
   - *Vai trò:* Thực nghiệm / Case Study tiêu biểu.
   - *Câu hỏi & Chiến lược:* Tác động nhân quả của thuế carbon năm 1991 của Thụy Điển lên lượng khí thải CO2 và GDP là gì? Sử dụng Phương pháp Kiểm soát Tổng hợp (Synthetic Control Method - SCM) so sánh Thụy Điển với một thực thể đối chứng giả định được xây dựng từ các quốc gia OECD khác.
   - *Điểm mạnh:* Minh chứng thực nghiệm xuất sắc cho thấy thuế carbon có thể giúp tách rời phát thải khỏi tăng trưởng GDP mà không gây hại cho nền kinh tế.
   - *Điểm yếu:* SCM bị giới hạn trong bối cảnh nghiên cứu một quốc gia duy nhất; kết quả có thể khó khái quát hóa hoàn toàn cho các nước đang phát triển.
   - *PDF:* [✅ Đã tải/Sẵn có qua Đại học Uppsala](https://www.diva-portal.org/smash/get/diva2:1316279/FULLTEXT01.pdf)

5. **Dechezleprêtre, Perkins & Neumayer (2015), Research Policy.** "Environmental regulation and the cross-border diffusion of new technology: Evidence from automobile patents".
   - *Vai trò:* Thực nghiệm / Nền tảng tài liệu.
   - *Câu hỏi & Chiến lược:* Quy định môi trường ảnh hưởng như thế nào đến việc chuyển giao công nghệ xanh quốc tế? Sử dụng dữ liệu bảng song phương cấp cặp quốc gia về việc nộp bằng sáng chế và đo lường tác động của "khoảng cách quy định".
   - *Điểm mạnh:* Đưa ra khái niệm cực kỳ quan trọng về "khoảng cách quy định" (regulatory distance), chỉ ra rằng sự tương đồng về tiêu chuẩn giữa các nước có ý nghĩa quan trọng hơn mức độ nghiêm ngặt tuyệt đối đối với việc chuyển giao công nghệ.
   - *Điểm yếu:* Phụ thuộc vào việc nộp đơn đăng ký bằng sáng chế của người nước ngoài làm biến đại diện cho chuyển giao công nghệ, vốn có thể phản ánh chiến lược bảo hộ hơn là chuyển giao thực sự.
   - *PDF:* [✅ Đã tải/Sẵn có qua LSE](https://eprints.lse.ac.uk/60456/1/__lse.ac.uk_storage_LIBRARY_Secondary_libfile_shared_repository_Content_Neumayer%2C%20E_Environmental%20regulation%20cross-border%20diffusion_Neumayer_Environmental%20regulation_2015.pdf)

6. **Hallegatte et al. (2011), World Bank Policy Research WP.** "From growth to green growth: a framework".
   - *Vai trò:* Tổng quan / Khung chính sách (Survey / Framework).
   - *Câu hỏi & Chiến lược:* Làm thế nào để tích hợp các chính sách môi trường vào các khung tăng trưởng kinh tế vĩ mô? Tổng hợp lý thuyết kinh tế học với thiết kế chính sách thực tế.
   - *Điểm mạnh:* Khung lý thuyết toàn diện, có cấu trúc chặt chẽ và được trích dẫn rất nhiều trong giới hoạch định chính sách toàn cầu.
   - *Điểm yếu:* Chỉ dừng lại ở mức độ khái niệm và mô tả; thiếu kiểm định thực nghiệm.
   - *PDF:* [✅ Đã tải/Sẵn có qua World Bank](https://documents1.worldbank.org/curated/en/782291468161358963/pdf/WPS5872.pdf)

## 7. Khuyến nghị
- **GO (nhưng cần THẬN TRỌNG)**: Khái niệm "tăng trưởng xanh toàn cầu" nói chung là quá rộng và dễ gặp vấn đề nội sinh nghiêm trọng. Tuy nhiên, việc thu hẹp nghiên cứu vào một khung khổ khu vực hoặc song phương là cực kỳ tiềm năng.
- **Rủi ro chính:** Việc thu thập và làm sạch dữ liệu chính sách môi trường nhất quán cho các nước đang phát triển, cùng với việc xử lý dữ liệu bằng sáng chế.
- **Bước tiếp theo gợi ý:** Tập trung vào một vi lỗ hổng (micro-gap) cụ thể có tính công bố cao: *"Liệu khoảng cách quy định môi trường giữa các nước ASEAN và các đối tác thương mại OECD lớn ảnh hưởng như thế nào đến dòng vốn đầu tư trực tiếp nước ngoài xanh (Green FDI) và luồng chuyển giao bằng sáng chế xanh?"*
- Sử dụng lệnh `/gap_map` (Skill **econ-position**) để phân tích sâu hơn 3 bài báo chủ chốt (2, 3, 5) và xác định chính xác vị thế đóng góp của dự án này.

## 8. Tài liệu đã lưu
- 📁 Thư mục chủ đề: `research/green-growth-global/`
- 📄 Báo cáo: `reports/scout_niche_check_v.md`
- 📚 Tham chiếu đã thêm vào: `references.bib`

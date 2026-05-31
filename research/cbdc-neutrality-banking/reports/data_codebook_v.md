# Từ điển Dữ liệu (Codebook): Dự án CBDC & Heterogeneity

| Tên biến | Đơn vị | Loại | Mô tả |
|:---------|:-------|:-----|:------|
| `bank_id` | ID | Category | Mã định danh duy nhất cho từng ngân hàng. |
| `city_id` | ID | Category | Thành phố nơi đặt trụ sở chính ngân hàng. |
| `quarter` | YYYY-QQ| Time | Mã thời gian theo quý. |
| `total_assets`| CNY | Numeric | Tổng tài sản của ngân hàng. |
| `deposits` | CNY | Numeric | Tổng tiền gửi dân cư và doanh nghiệp. |
| `loans` | CNY | Numeric | Tổng dư nợ cho vay khách hàng. |
| `npl` | % | Numeric | Tỷ lệ nợ xấu. |
| `car` | % | Numeric | Hệ số an toàn vốn. |
| `roa` | % | Numeric | Tỷ suất sinh lời trên tổng tài sản. |
| `pilot_dummy` | 0/1 | Dummy | 1 nếu thành phố có thí điểm e-CNY, 0 nếu không. |
| `is_small` | 0/1 | Dummy | 1 cho Ngân hàng Nông thôn/Tư nhân, 0 cho Quốc doanh/Cổ phần. |
| `city_gdp` | CNY | Numeric | Tổng sản phẩm quốc nội của thành phố thí điểm. |
| `digital_fin` | Index| Numeric | Điểm chỉ số Tài chính số của ĐH Bắc Kinh. |
| `pop_size` | Người | Numeric | Tổng dân số của thành phố. |

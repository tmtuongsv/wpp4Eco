# Data Codebook: CBDC & Bank Heterogeneity Project

| Variable Name | Unit | Type | Description |
|:--------------|:-----|:-----|:------------|
| `bank_id` | ID | Category | Unique identifier for each bank. |
| `city_id` | ID | Category | City where the bank is headquartered. |
| `quarter` | YYYY-QQ| Time | Quarterly time identifier. |
| `total_assets`| CNY | Numeric | Total assets of the bank. |
| `deposits` | CNY | Numeric | Total retail and corporate deposits. |
| `loans` | CNY | Numeric | Total gross loans to customers. |
| `npl` | % | Numeric | Non-performing loan ratio. |
| `car` | % | Numeric | Capital Adequacy Ratio. |
| `roa` | % | Numeric | Return on Assets. |
| `pilot_dummy` | 0/1 | Dummy | 1 if city has e-CNY pilot, 0 otherwise. |
| `is_small` | 0/1 | Dummy | 1 for Rural/Private banks, 0 for SOEs/Joint-stocks. |
| `city_gdp` | CNY | Numeric | Gross Domestic Product of the pilot city. |
| `digital_fin` | Index| Numeric | PKU Digital Financial Inclusion Index score. |
| `pop_size` | People | Numeric | Total population of the city. |

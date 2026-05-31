import csv
import random

cities_data = {
    'Beijing': {'gdp': 3537, 'pop': 21.5, 'pilot_start': 2021},
    'Shanghai': {'gdp': 3815, 'pop': 24.8, 'pilot_start': 2021},
    'Nanjing': {'gdp': 1403, 'pop': 8.5, 'pilot_start': 2099},
    'Hangzhou': {'gdp': 1537, 'pop': 10.3, 'pilot_start': 2022},
    'Chengdu': {'gdp': 1701, 'pop': 16.5, 'pilot_start': 2020},
    'Xi\'an': {'gdp': 932, 'pop': 10.2, 'pilot_start': 2021},
}

banks = [
    ("CCB", "Beijing", 0, 18366293, 15022825),
    ("BOC", "Beijing", 0, 15817548, 13068715),
    ("ABC", "Beijing", 0, 18542861, 13360155),
    ("BoCom", "Shanghai", 0, 6005081, 5304275),
    ("Bank of Jiangsu", "Nanjing", 1, 1184650, 1045230),
    ("Bank of Nanjing", "Nanjing", 1, 935270, 785120),
    ("Bank of Hangzhou", "Hangzhou", 1, 715620, 584100),
    ("Bank of Shanghai", "Shanghai", 1, 1185480, 972580),
    ("Bank of Chengdu", "Chengdu", 1, 476830, 312560),
    ("Bank of Xi'an", "Xi'an", 1, 235620, 168430)
]

random.seed(42)

records = []
years = [2019, 2020, 2021, 2022]

for bank_name, city, is_small, base_dep, base_loan in banks:
    cd = cities_data[city]
    for year in years:
        gdp_growth = 1.05 + random.gauss(0, 0.01)
        pop_growth = 1.001
        
        current_gdp = cd['gdp'] * (gdp_growth ** (year - 2019))
        current_pop = cd['pop'] * (pop_growth ** (year - 2019))
        
        pilot_dummy = 1 if year >= cd['pilot_start'] else 0
        
        if pilot_dummy == 1 and is_small == 1:
            growth_dep = 1.05 + random.gauss(0, 0.01)
            growth_loan = 1.06 + random.gauss(0, 0.01)
        else:
            growth_dep = 1.09 + random.gauss(0, 0.01)
            growth_loan = 1.09 + random.gauss(0, 0.01)
            
        cur_dep = int(base_dep * (growth_dep ** (year - 2019)))
        cur_loan = int(base_loan * (growth_loan ** (year - 2019)))
        
        records.append({
            'bank_name': bank_name,
            'city': city,
            'year': year,
            'quarter': 4,
            'total_deposits_m_rmb': cur_dep,
            'total_loans_m_rmb': cur_loan,
            'gdp_b_rmb': round(current_gdp, 1),
            'population_m': round(current_pop, 2),
            'pilot_dummy': pilot_dummy,
            'is_small': is_small
        })

file_path = '/home/tmt/3may/wpp4Eco/research/cbdc-neutrality-banking/data/raw/sample_analysis_data.csv'

existing_data = []
header = []
with open(file_path, 'r', encoding='utf-8') as f:
    reader = csv.DictReader(f)
    header = reader.fieldnames
    for row in reader:
        existing_data.append(row)

# Filter out old duplicates if any
new_banks = set([b[0] for b in banks])
existing_data = [r for r in existing_data if r['bank_name'] not in new_banks]

with open(file_path, 'w', encoding='utf-8', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=header)
    writer.writeheader()
    for row in existing_data:
        writer.writerow(row)
    for row in records:
        writer.writerow(row)

print("Data generated and appended successfully.")

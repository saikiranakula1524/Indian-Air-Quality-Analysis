# Indian-Air-Quality-Analysis
End-to-end air quality analysis project using synthetic Indian AQI data. Built with Python, SQL, Excel, Power BI (DAX), and an interactive HTML dashboard.

**IMPORTANT: All included measurements are SYNTHETIC. They are generated for dashboard demonstration and are NOT actual CPCB measurements or evidence about pollution in any city.**

## Included
- `air_quality_synthetic.csv`: 32,880 city-day records (15 cities, 2020-2025), deterministic seed 42.
- `Air_Quality_Analysis.xlsx`: styled city, month, season summaries, daily observations and charts.
- `analysis.sql`: SQLite analyses (rankings, seasonality, year-on-year).
- `Measures.dax`, `PowerBI_Setup.md`: ready-to-paste measures and precise Power BI dashboard steps.
- `interactive_dashboard.html`: self-contained browser dashboard with city and year filters and daily record detail.
- `generate_data.py`: reproducible synthetic dataset generator and basic analysis.

## Analysis questions
1. Compare city average PM2.5 and AQI.
2. Compare seasonal PM2.5 by city.
3. Rank highest PM2.5 cities.
4. Track monthly and yearly changes.

## Real-world data replacement
Obtain actual city-day data from CPCB (https://airquality.cpcb.gov.in/AQI_India_Iframe/) or the Zenodo archived bulletin dataset (https://zenodo.org/records/11146316). Align names/units and verify sampling and missingness before replacing demo data. AQI must come from a documented official method; never derive it from the synthetic approximation. Missing data and unequal station coverage may bias city rankings.

## Reproduce
`pip install pandas numpy matplotlib openpyxl` then `python generate_data.py`. Import the CSV into SQLite (e.g. DB Browser for SQLite) as `air_quality` and execute `analysis.sql`. Open Excel workbook and HTML dashboard directly.


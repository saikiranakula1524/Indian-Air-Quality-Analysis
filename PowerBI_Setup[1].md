# Power BI interactive report build

1. Home > Get data > Text/CSV > `air_quality_synthetic.csv`. Select Transform Data. Set Date to Date, City/Season to Text, Year/Month to Whole number and pollutant columns to Decimal number. Rename query **AirQuality**. Close & Apply.
2. Modeling > New table: `Calendar = CALENDAR(MIN(AirQuality[Date]), MAX(AirQuality[Date]))`. Mark Calendar as date table; connect Calendar[Date] (one) to AirQuality[Date] (many).
3. Modeling > New measure: add each measure from `Measures.dax` separately.
4. Page 1 Overview: cards Average AQI, Average PM2.5, Cities, Days Observed; clustered bar City by Average PM2.5; map City with Latitude/Longitude and Average AQI (set lat/lon data categories); donut AQI_Category by count of rows.
5. Page 2 Seasonality: line chart Calendar[Date] by Average PM2.5; clustered columns Season by Average PM2.5; matrix City x Season with Average PM2.5. Sort Season by a numeric SeasonSort column (Winter=1, Summer=2, Monsoon=3, Post-monsoon=4).
6. Page 3 City Deep Dive: line Calendar[Date] by Average AQI; table Date, City, PM2_5, PM10, NO2, SO2, O3, AQI, AQI_Category; bar Year by Average PM2.5.
7. Add a **City slicer** using AirQuality[City] on page 1; set style Dropdown, search on, multi-select enabled. View > Sync slicers: sync and show on all 3 pages. Add Year slicer similarly. Confirm selecting Delhi updates all charts and detail rows.
8. Theme: navy #17324D, teal #0E9F9A, amber #F5A623. Place synthetic-data disclosure in report footer. Save as `Indian_Air_Quality.pbix` in Power BI Desktop.

Note: A native .pbix cannot be authored in this environment. The included interactive HTML dashboard is functional now; this guide reproduces the design in Power BI.

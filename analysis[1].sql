-- SQLite | Load air_quality_synthetic.csv into table air_quality first.
-- Synthetic demonstration data, not observed CPCB data.
SELECT City, ROUND(AVG(PM2_5),2) AS avg_pm25, ROUND(AVG(AQI),2) AS avg_aqi FROM air_quality GROUP BY City ORDER BY avg_pm25 DESC;
SELECT City, Season, ROUND(AVG(PM2_5),2) AS avg_pm25 FROM air_quality GROUP BY City,Season ORDER BY City,avg_pm25 DESC;
SELECT City, Year, ROUND(AVG(PM2_5),2) AS avg_pm25 FROM air_quality GROUP BY City,Year ORDER BY City,Year;
SELECT City, SUM(CASE WHEN AQI>200 THEN 1 ELSE 0 END) AS poor_or_worse_days FROM air_quality GROUP BY City ORDER BY poor_or_worse_days DESC;
WITH yearly AS (SELECT City,Year,AVG(PM2_5) pm FROM air_quality GROUP BY City,Year) SELECT City,Year,ROUND(pm,2) avg_pm25,ROUND(pm-LAG(pm) OVER(PARTITION BY City ORDER BY Year),2) yoy_change FROM yearly;

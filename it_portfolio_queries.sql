Project 2

-- Query 1: Total IT Spending by Agency (FY2025)

SELECT 
    agencyName,
    COUNT(*) AS total_investments,
    ROUND(SUM("FY2025 Internal Funding"), 2) AS total_fy2025_funding
FROM "IT Portfolio"
WHERE agencyName IS NOT NULL
GROUP BY agencyName
ORDER BY total_fy2025_funding DESC
LIMIT 15;

-- Query 2: Government-wide IT Funding Trend FY2020–FY2025

SELECT 
    ROUND(SUM("FY2020 Internal Funding"), 2) AS FY2020,
    ROUND(SUM("FY2021 Internal Funding"), 2) AS FY2021,
    ROUND(SUM("FY2022 Internal Funding"), 2) AS FY2022,
    ROUND(SUM("FY2023 Internal Funding"), 2) AS FY2023,
    ROUND(SUM("FY2024 Internal Funding"), 2) AS FY2024,
    ROUND(SUM("FY2025 Internal Funding"), 2) AS FY2025
FROM "IT Portfolio";

-- Query 3: Investment Type Breakdown

SELECT 
    typeOfInvestment,
    COUNT(*) AS total_investments,
    ROUND(SUM("FY2025 Internal Funding"), 2) AS total_funding
FROM "IT Portfolio"
WHERE typeOfInvestment IS NOT NULL
GROUP BY typeOfInvestment
ORDER BY total_funding DESC;

-- Query 4: Top 15 Largest Individual IT Investments (FY2025)

SELECT 
    agencyName,
    investmentTitle,
    typeOfInvestment,
    ROUND("FY2025 Internal Funding", 2) AS fy2025_funding
FROM "IT Portfolio"
WHERE "FY2025 Internal Funding" IS NOT NULL
ORDER BY fy2025_funding DESC
LIMIT 15;

-- Query 5: Agency Investment Count and Average Funding
SELECT 
    agencyName,
    COUNT(*) AS total_investments,
    ROUND(AVG("FY2025 Internal Funding"), 2) AS avg_investment_size,
    ROUND(SUM("FY2025 Internal Funding"), 2) AS total_funding
FROM "IT Portfolio"
WHERE agencyName IS NOT NULL
GROUP BY agencyName
ORDER BY total_investments DESC
LIMIT 15;

-- Query 6: Year-over-Year Funding Change by Agency
SELECT 
    agencyName,
    ROUND(SUM("FY2024 Internal Funding"), 2) AS FY2024,
    ROUND(SUM("FY2025 Internal Funding"), 2) AS FY2025,
    ROUND(SUM("FY2025 Internal Funding") - SUM("FY2024 Internal Funding"), 2) AS funding_change,
    ROUND((SUM("FY2025 Internal Funding") - SUM("FY2024 Internal Funding")) / SUM("FY2024 Internal Funding") * 100, 2) AS pct_change
FROM "IT Portfolio"
WHERE agencyName IS NOT NULL
GROUP BY agencyName
ORDER BY pct_change DESC
LIMIT 15;
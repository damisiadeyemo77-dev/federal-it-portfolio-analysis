# Federal IT Portfolio Analysis — Government-wide FY2025

## Overview
Analysis of federal government IT investment data sourced from the IT Dashboard (itdashboard.gov). This project examines IT spending trends, investment types, and agency-level funding across the federal government using SQL and Power BI, framed within the context of FITARA (Federal IT Acquisition Reform Act) oversight.

## Tools Used
- SQLite / DB Browser for SQLite
- Power BI Desktop
- ITDashboard.gov (public dataset)

## FITARA Context
The Federal IT Acquisition Reform Act (FITARA) was enacted to strengthen CIO authority over federal IT investments and improve accountability for IT spending. The IT Dashboard was created to provide transparency into how agencies manage and report their IT portfolios. This analysis examines government-wide IT investment patterns relevant to FITARA compliance and oversight.

## Key Findings
1. **Department of Defense dominates federal IT spending** at nearly $30K (millions) in FY2025 — more than double the next largest agency, Department of Homeland Security.
2. **Federal IT spending nearly quadrupled from FY2020 to FY2025** — growing from $26K to $102K (millions), with the sharpest increase between FY2020 and FY2021 likely reflecting COVID-era digital transformation investment.
3. **Standard IT Investments account for 47.49% of all federal IT funding** followed by Major IT Investments at 30.83%, indicating a portfolio weighted toward ongoing operational systems over large-scale modernization projects.
4. **Enterprise Information Technology and Army IT Personnel Support** are the two largest individual IT investments government-wide in FY2025, both exceeding $1 billion.

## Dashboard Preview
![Dashboard](it_dashboard_screenshot.png)

## Files
- `it_portfolio_queries.sql` — All SQL queries used in the analysis
- `it_portfolio.pbix` — Power BI dashboard file
- `it_dashboard_screenshot.png` — Dashboard preview

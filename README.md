markdown
# Real Estate Unit Cost & Market Benchmarking (SQL Server & Power BI)

![Dashboard Preview](dashboard_preview.png)

## 📌 Project Overview
End-to-end data analysis project evaluating residential unit sales prices (price per m²), market liquidity, and price dispersion across micro-markets (neighborhoods, socioeconomic strata, and property types). 

Designed with a **Cost Controlling & Real Estate Benchmarking** approach to distinguish high-liquidity markets from statistical noise caused by low sample sizes.

## 🛠️ Tech Stack & Architecture
* **SQL Server (T-SQL):** Data profiling, null-handling (`ISNULL`), liquidity segmentation (`CASE WHEN`), and creation of an analytical database view (`vw_mercado_inmobiliario_sm`).
* **Power BI & DAX:** Dynamic weighted averages (`SUMX` / `DIVIDE`), Interquartile Range (`P75 - P25`), and relative volatility metrics.

## 💡 Key Analytical Findings
1. **Sample Size & Outlier Detection:** Identified an artificial price spike in Stratum 1 driven by low sample volume (<15 listings) and portal classification defaults, implementing a minimum liquidity threshold to prevent budget distortion.
2. **Prime Coastal Micro-Markets:** Luxury coastal corridors (Pozos Colorados, Bello Horizonte, Don Jaca) command the highest unit costs, often listed with uncategorized strata (`No especificado`) due to new off-plan developments.
3. **Price Dispersion (P75–P25):** High-end segments exhibit wider interquartile spreads, reflecting the coexistence of older residential stock and modern luxury developments within the same zone.

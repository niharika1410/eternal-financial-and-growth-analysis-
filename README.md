# 📊 Eternal Financial & Growth Analysis

[![Excel](https://img.shields.io/badge/Excel-Financial%20Modeling-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/Excel/)
[![SQL](https://img.shields.io/badge/SQL-ANSI%20Queries-336791?style=for-the-badge&logo=postgresql&logoColor=white)](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/SQL/)
[![Power BI](https://img.shields.io/badge/Power_BI-Executive%20Dashboards-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/PowerBI/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

> **Institutional-Grade Financial, Growth, and Segment Intelligence on Eternal Limited** (formerly **Zomato Limited**), evaluating the multi-engine scaling of **Food Delivery**, **Blinkit (Quick Commerce)**, **Hyperpure (B2B)**, and **Going-Out (District)** from **Q1 FY23 to Q3 FY25**.

---

## 📌 Executive Summary

Over 11 quarters (**Q1 FY23 – Q3 FY25**), **Eternal Limited** transformed from a loss-making single-service platform into a highly profitable consumer internet conglomerate.

### 🔑 Key Quantified Highlights:
* 🚀 **Revenue Hyper-Growth**: Consolidated revenue grew **+283%** from **₹1,414 Cr** (Q1 FY23) to **₹5,415 Cr** (Q3 FY25) — a **56.3% CAGR**.
* 📈 **Profitability Inflection (Q1 FY24)**: Adjusted EBITDA turned positive for the first time at **₹12 Cr** in Q1 FY24, expanding to **₹422 Cr (7.8% margin)** in Q3 FY25 (**+1,840 bps margin expansion**).
* ⚡ **Quick Commerce Dominance (Blinkit)**: Blinkit GOV surged **+559%** from ₹1,186 Cr to **₹7,815 Cr**, expanding the dark store network from **370 to 1,004 stores**, and achieving positive standalone Adjusted EBITDA (**+₹22 Cr** in Q3 FY25).
* 📉 **Operating Leverage Unleashed**: Combined Marketing and Employee expense ratios contracted by **-2,508 basis points** (from 47.1% to 22.0% of revenue).

---

## 🗂️ Project Repository Structure

```
eternal-financial-growth-analysis/
├── Data/                                    # Clean raw datasets & source citations
│   ├── eternal_quarterly_financials.csv     # Consolidated P&L, GOV, expenses & margins
│   ├── eternal_segment_performance.csv      # Segment revenue, GOV, take rates & EBITDA
│   ├── eternal_operational_kpis.csv         # AOV, orders, dark stores & MTU metrics
│   ├── eternal_data_dictionary.csv          # Column descriptions, units & data types
│   └── data_sources_citation.md             # SEBI filings & Investor Relations citations
│
├── Excel/                                   # Financial models & documentation
│   ├── Eternal_Financial_Growth_Analysis_Model.csv   # Master multi-period analysis model
│   ├── Eternal_Financial_Statements_Model.csv        # Detailed cost structure & P&L bridge
│   ├── Eternal_Segment_Unit_Economics.csv            # Segment comparison & unit metrics
│   └── Excel_Model_Documentation.md                  # Formulas, cell references & methodology
│
├── SQL/                                     # Beginner-friendly relational SQL scripts
│   ├── 01_schema_definitions.sql            # DDL create table script with constraints
│   ├── 02_seed_data.sql                     # ANSI SQL insert statements for all tables
│   ├── 03_basic_financial_analysis_queries.sql       # Margins, cost ratios & CASE statements
│   ├── 04_growth_and_segment_queries.sql             # Segment joins, take rates & YoY growth
│   └── sql_analysis_results.md              # Query execution log with tabular outputs
│
├── PowerBI/                                 # Power BI specifications, DAX & import-ready tables
│   ├── tables/                              # CSV datasets for direct Power BI Desktop import
│   │   ├── annual_financials.csv            # FY23–FY25 aggregated P&L, GOV, orders & margins
│   │   ├── quarterly_results.csv            # 11-quarter P&L with sort order & cost ratios
│   │   ├── balance_sheet.csv                # Consolidated Balance Sheet FY23 & FY24 (Ind AS)
│   │   ├── cash_flow.csv                    # Cash Flow Statement FY23 & FY24 (Ind AS)
│   │   ├── key_ratios.csv                   # Margins, take rates, AOV, YoY growth & KPIs
│   │   ├── segment_revenue.csv              # Segment revenue, GOV & revenue share per quarter
│   │   └── segment_profitability.csv        # Segment EBITDA, contribution margin & take rate
│   ├── PowerBI_Dashboard_Specification.md   # Design system, layout grid & canvas specs
│   ├── DAX_Measures_and_Calculated_Columns.dax       # Production-ready DAX measure library
│   └── powerbi_data_model_guide.md          # Import guide, relationships & data model docs
│
├── Screenshots/                             # High-resolution visual dashboard previews
│   ├── 01_executive_overview_dashboard.svg  # Executive overview dashboard render
│   ├── 02_growth_and_segments_dashboard.svg # Growth and segment comparison render
│   ├── 03_profitability_and_strategy_dashboard.svg   # Cost structure & strategy matrix
│   └── 04_sql_query_execution_preview.svg   # SQL execution preview in dark IDE theme
│
├── Insights/                                # Strategic analysis & executive decks
│   ├── Eternal_Strategic_Insights_Report.md # Institutional analysis of moat & drivers
│   └── Strategic_Recommendations_Executive_Deck.md   # 4-Pillar strategic roadmap
│
├── README.md                                # Master repository documentation
└── .gitignore                               # Clean repository filter rules
```

---

## 🖥️ Power BI Executive Dashboards

### 1. Executive Overview Dashboard
Comprehensive C-Suite scorecard tracking consolidated revenue, GOV, Adjusted EBITDA margin, order volumes, and net profit.

![Executive Overview Dashboard](Screenshots/01_executive_overview_dashboard.svg)

---

### 2. Growth & Segments Dashboard
Comparative view evaluating the hyper-growth of Blinkit Quick Commerce versus the steady cash-flow generation of Food Delivery, Hyperpure B2B, and District.

![Growth and Segments Dashboard](Screenshots/02_growth_and_segments_dashboard.svg)

---

### 3. Profitability & Strategy Dashboard
Operating leverage breakdown showing fixed overhead dilution, employee cost trajectories, marketing efficiencies, and the Strategic Portfolio Matrix.

![Profitability & Strategy Dashboard](Screenshots/03_profitability_and_strategy_dashboard.svg)

> **Note**: The screenshots above are design reference previews showing the intended layout and visual system. The actual interactive dashboards should be built in **Power BI Desktop** using the import-ready CSV tables and DAX measures provided in the `PowerBI/` folder. See `powerbi_data_model_guide.md` for step-by-step import instructions.

---

## 📋 Power BI Import-Ready Tables

Seven CSV datasets in `PowerBI/tables/` are ready for direct import via **Home → Get Data → Text/CSV** in Power BI Desktop:

| Table | File | Rows | Description |
| :--- | :--- | :--- | :--- |
| **Annual Financials** | `tables/annual_financials.csv` | 3 | FY23, FY24, FY25 aggregated revenue, expenses, EBITDA, PAT, GOV, orders & margin ratios |
| **Quarterly Results** | `tables/quarterly_results.csv` | 11 | Full quarterly P&L (Q1 FY23 – Q3 FY25) with sort order and pre-calculated cost ratios |
| **Balance Sheet** | `tables/balance_sheet.csv` | 52 | Consolidated Balance Sheet for FY23 and FY24 with Ind AS line items (INR Crores) |
| **Cash Flow** | `tables/cash_flow.csv` | 42 | Cash Flow Statement for FY23 and FY24 by Operating/Investing/Financing activities |
| **Key Ratios** | `tables/key_ratios.csv` | 11 | Quarterly margins, take rates, AOV, revenue/order, YoY growth, dark stores, MTU |
| **Segment Revenue** | `tables/segment_revenue.csv` | 44 | Segment revenue, GOV, take rate & revenue share % (4 segments × 11 quarters) |
| **Segment Profitability** | `tables/segment_profitability.csv` | 44 | Segment EBITDA, contribution margin, take rate & EBITDA-to-GOV % |

---

## 🗄️ Relational Database & SQL Showcase

The database is built on a clean **Star Schema** with `dim_period` as the central dimension table connected to `fact_financials`, `fact_segment_performance`, and `fact_operational_kpis`.

![SQL Execution Preview](Screenshots/04_sql_query_execution_preview.svg)

### Sample Query: Segment Economics & Profitability Status
```sql
SELECT 
    p.quarter,
    s.segment_name,
    s.segment_revenue_inr_cr AS revenue_cr,
    s.segment_gov_inr_cr AS gov_cr,
    ROUND((s.segment_revenue_inr_cr / s.segment_gov_inr_cr) * 100, 2) AS take_rate_pct,
    s.contribution_margin_pct,
    s.adjusted_ebitda_inr_cr AS adj_ebitda_cr,
    CASE 
        WHEN s.adjusted_ebitda_inr_cr > 0 THEN 'Profitable'
        WHEN s.contribution_margin_pct > 0 THEN 'Contribution Positive'
        ELSE 'Loss Making'
    END AS segment_status
FROM fact_segment_performance s
JOIN dim_period p ON s.period_id = p.period_id
WHERE p.quarter = 'Q3 FY25'
ORDER BY s.segment_revenue_inr_cr DESC;
```

---

## 📊 Segment Performance Overview (Q3 FY25)

| Business Segment | Revenue (₹ Cr) | GOV (₹ Cr) | Take Rate (%) | Contribution Margin (%) | Adj. EBITDA (₹ Cr) | Strategic Role |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Food Delivery** | ₹2,138 Cr | ₹10,320 Cr | 20.72% | +7.80% | **+₹387 Cr** | Mature Cash Cow & Profit Engine |
| **Quick Commerce (Blinkit)** | ₹1,412 Cr | ₹7,815 Cr | 18.07% | +4.60% | **+₹22 Cr** | Hyper-Growth Growth Engine |
| **Hyperpure (B2B)** | ₹1,660 Cr | ₹1,660 Cr | 100.00% | -0.40% | -₹15 Cr | Restaurant Procurement Moat |
| **Going-Out & District** | ₹205 Cr | ₹205 Cr | 100.00% | +21.40% | **+₹28 Cr** | High-Margin Live Events Platform |
| **Consolidated Total** | **₹5,415 Cr** | **₹20,140 Cr** | **26.89%** | — | **+₹422 Cr** | **7.79% EBITDA Margin** |

---

## 💡 Strategic Recommendations

1. **Quick Commerce Dark Store Densification**: Accelerate Blinkit store rollout from 1,004 to **2,000 stores by FY26**, reducing delivery radius below 1.2 km and increasing non-grocery share to 35% of GOV.
2. **Capital Allocation & Cash Recycling**: Reinvest Food Delivery's annual ₹1,200–₹1,500 Cr operating cash flow directly into quick commerce infrastructure while retaining a ₹10,000+ Cr liquid war chest.
3. **Hyperpure Private Label Scaling**: Introduce high-margin private label staples to the 122,000+ restaurant network to achieve full operating breakeven by Q2 FY26.
4. **District Entertainment App Carve-Out**: Scale the District live entertainment and dining-out app to capture high-margin ticketing revenue with minimal variable fulfillment costs.

---

## 📚 Data Citations & Verification
- **Primary Data Sources**: Eternal Limited (formerly Zomato Ltd.) Shareholder Letters, SEBI (LODR) filings, and Investor Presentations (Q1 FY23 to Q3 FY25).
- **Compliance & Integrity**: All figures represent reported corporate disclosures. Calculated figures (Take Rates, AOV, Growth %, Expense Ratios) are documented transparently in [data_sources_citation.md](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/Data/data_sources_citation.md).

---

## 👤 Recruiter & Reviewer Quick-Start
* **Finance / FP&A Roles**: Review [Excel_Model_Documentation.md](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/Excel/Excel_Model_Documentation.md) and [Eternal_Financial_Growth_Analysis_Model.csv](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/Excel/Eternal_Financial_Growth_Analysis_Model.csv).
* **Data Analyst / SQL Roles**: Review [03_basic_financial_analysis_queries.sql](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/SQL/03_basic_financial_analysis_queries.sql) and [sql_analysis_results.md](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/SQL/sql_analysis_results.md).
* **BI / Visualization Roles**: Review [DAX_Measures_and_Calculated_Columns.dax](PowerBI/DAX_Measures_and_Calculated_Columns.dax) and [powerbi_data_model_guide.md](PowerBI/powerbi_data_model_guide.md) for the import-ready table setup.
* **Strategy / Consulting Roles**: Review [Eternal_Strategic_Insights_Report.md](file:///c:/Users/nihar/OneDrive/Desktop/eternal%20project/Insights/Eternal_Strategic_Insights_Report.md).

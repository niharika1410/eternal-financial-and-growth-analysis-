# Excel Financial & Growth Model Documentation

## 1. Executive Summary & Workbook Architecture
This financial model evaluates the financial and operating performance of **Eternal Limited** across 11 quarters (**Q1 FY23 to Q3 FY25**). The workbook is structured into modular sheets designed for corporate finance analysts, strategy associates, and investment banking professionals.

### Workbook Sheet Layout:
1. **`01_Raw_Financials`**: Audited and quarterly disclosures of consolidated P&L and segment metrics.
2. **`02_Financial_Analysis`**: Revenue trajectories, cost structure breakdown, operating leverage ratios, and EBITDA/PAT margin bridges.
3. **`03_Growth_&_Operations`**: Gross Order Value (GOV), order volumes, Average Order Value (AOV), take rates, and revenue per order.
4. **`04_Segment_DeepDive`**: Direct comparative economics of **Food Delivery**, **Quick Commerce (Blinkit)**, **Hyperpure (B2B)**, and **Going-Out (District)**.
5. **`05_Insights_&_Findings`**: Quantified business takeaways, inflection points, and strategic takeaways.

---

## 2. Key Excel Formulas & Methodologies

### A. Growth Metrics
- **Year-over-Year (YoY) Growth (%)**:
  ```excel
  =(C6 - C2) / C2
  ```
  *(Example: Q1 FY24 Revenue vs Q1 FY23 Revenue)*

- **Quarter-over-Quarter (QoQ) Growth (%)**:
  ```excel
  =(C3 - C2) / C2
  ```
  *(Example: Q2 FY23 Revenue vs Q1 FY23 Revenue)*

### B. Profitability & Margin Calculations
- **Adjusted EBITDA Margin (%)**:
  ```excel
  =EBITDA_Adj / Revenue_Operations
  ```
- **PAT Margin (%)**:
  ```excel
  =PAT_Consolidated / Revenue_Operations
  ```
- **Cost-to-Revenue Ratio (%)**:
  ```excel
  =Expense_Line_Item / Revenue_Operations
  ```
  *(Used for Delivery Costs, Employee Costs, Marketing & Ad Costs to evaluate operating leverage)*

### C. Operational & Unit Economics Formulas
- **Consolidated Average Order Value (AOV)**:
  ```excel
  =(Consolidated_GOV_Cr * 10000000) / (Consolidated_Orders_Mn * 1000000)
  ```
- **Blended Revenue Per Order**:
  ```excel
  =(Revenue_Operations_Cr * 10000000) / (Consolidated_Orders_Mn * 1000000)
  ```
- **Segment Take Rate (%)**:
  ```excel
  =(Segment_Revenue_Cr / Segment_GOV_Cr)
  ```
- **Blinkit Store Throughput (GOV / Store / Day)**:
  ```excel
  =(Blinkit_GOV_Cr * 10000000) / (Blinkit_Dark_Stores * 90) / 100000
  ```

---

## 3. Dedicated Insights Sheet Summary

### Key Quantified Insights:
1. **Revenue Hyper-Growth**: Revenue grew **283%** from ₹1,414 Cr in Q1 FY23 to ₹5,415 Cr in Q3 FY25 (a **56.3% CAGR**).
2. **Turnaround Inflection (Q1 FY24)**: Adjusted EBITDA turned positive for the first time at **₹12 Cr** in Q1 FY24 (up from -₹150 Cr in Q1 FY23), driven by food delivery contribution expansion and Blinkit loss reduction.
3. **Quick Commerce (Blinkit) Dominance**:
   - GOV exploded from ₹1,186 Cr in Q1 FY23 to **₹7,815 Cr** in Q3 FY25 (**+559% growth**).
   - Dark store footprint expanded from 370 stores to **1,004 stores** (+171%).
   - Adjusted EBITDA turned profitable in Q3 FY25 at **+₹22 Cr** (0.28% of GOV), proving the standalone viability of quick commerce at scale.
4. **Operating Leverage Unleashed**:
   - Employee expense ratio dropped from **25.7%** in Q1 FY23 to **12.6%** in Q3 FY25 (**-1,310 bps leverage**).
   - Advertising and promotion expense ratio contracted from **21.4%** to **9.4%** (**-1,200 bps leverage**), demonstrating organic consumer pull and platform network effects.
5. **Food Delivery Stability**: Mature cash cow generating **₹387 Cr** Adjusted EBITDA in Q3 FY25 with a stable **20.7% take rate** and **7.8% contribution margin**.

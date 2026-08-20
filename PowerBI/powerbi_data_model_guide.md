# Power BI Data Model — Import Guide & Table Reference

## 1. Power BI–Ready Tables

All 7 CSV tables are in **`PowerBI/tables/`** and can be imported directly into Power BI Desktop via **Home → Get Data → Text/CSV**.

| # | File | Rows | Columns | Description |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `annual_financials.csv` | 3 | 22 | FY23, FY24, FY25 aggregated revenue, expenses, EBITDA, PAT, GOV, orders, and margin ratios |
| 2 | `quarterly_results.csv` | 11 | 24 | Full quarterly P&L (Q1 FY23 – Q3 FY25) with sort order and pre-calculated cost-structure ratios |
| 3 | `balance_sheet.csv` | 52 | 5 | Consolidated Balance Sheet for FY23 and FY24 (Ind AS line items, INR Crores) |
| 4 | `cash_flow.csv` | 42 | 5 | Cash Flow Statement for FY23 and FY24 by Operating/Investing/Financing activities |
| 5 | `key_ratios.csv` | 11 | 21 | Quarterly margins, cost ratios, take rates, AOV, revenue/order, YoY growth, and operational KPIs |
| 6 | `segment_revenue.csv` | 44 | 8 | Segment revenue, GOV, take rate, and revenue share % for all 4 segments across 11 quarters |
| 7 | `segment_profitability.csv` | 44 | 11 | Segment EBITDA, contribution margin, take rate, EBITDA-to-GOV %, and EBITDA margin on revenue |

---

## 2. Data Sources for Each Table

| Table | Derived From | Method |
| :--- | :--- | :--- |
| `annual_financials` | `Data/eternal_quarterly_financials.csv` | Sum of quarterly values grouped by `fiscal_year`; margins = metric / revenue × 100 |
| `quarterly_results` | `Data/eternal_quarterly_financials.csv` | Direct mapping + calculated ratio columns |
| `balance_sheet` | Eternal Ltd Audited Annual Reports (FY23 & FY24) | Extracted from Consolidated Balance Sheet per Ind AS |
| `cash_flow` | Eternal Ltd Audited Annual Reports (FY23 & FY24) | Extracted from Consolidated Cash Flow Statement per Ind AS |
| `key_ratios` | `Data/eternal_quarterly_financials.csv` + `Data/eternal_operational_kpis.csv` + `Data/eternal_segment_performance.csv` | Calculated margin %, take rates, AOV, growth rates, and operational metrics |
| `segment_revenue` | `Data/eternal_segment_performance.csv` | Direct mapping + revenue share = segment rev / total segment rev × 100 |
| `segment_profitability` | `Data/eternal_segment_performance.csv` | Direct mapping + EBITDA-to-GOV % and EBITDA margin on revenue % |

---

## 3. Step-by-Step Power BI Desktop Import

### Step 1: Import CSV files
1. Open **Power BI Desktop**.
2. Click **Home → Get Data → Text/CSV**.
3. Navigate to the `PowerBI/tables/` folder.
4. Import each CSV one at a time. Power BI will auto-detect column types.

### Step 2: Rename tables (optional)
After import, rename the tables in the Model view for clarity:
- `annual_financials` → `Annual Financials`
- `quarterly_results` → `Quarterly Results`
- `balance_sheet` → `Balance Sheet`
- `cash_flow` → `Cash Flow`
- `key_ratios` → `Key Ratios`
- `segment_revenue` → `Segment Revenue`
- `segment_profitability` → `Segment Profitability`

### Step 3: Sort quarters chronologically
In **Data view**, for any table containing a `quarter` column:
1. Click the `quarter` column.
2. Click **Column tools → Sort by Column → sort_order**.

This ensures Q1 FY23 → Q3 FY25 order instead of alphabetical.

### Step 4: Configure relationships
Go to **Model view**. Power BI may auto-detect some relationships. Verify or create:

| From Table | From Column | To Table | To Column | Cardinality | Cross Filter |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Quarterly Results` | `quarter` | `Key Ratios` | `quarter` | 1 : 1 | Both |
| `Quarterly Results` | `quarter` | `Segment Revenue` | `quarter` | 1 : Many | Single |
| `Quarterly Results` | `quarter` | `Segment Profitability` | `quarter` | 1 : Many | Single |
| `Quarterly Results` | `fiscal_year` | `Annual Financials` | `fiscal_year` | Many : 1 | Single |
| `Balance Sheet` | `fiscal_year` | `Annual Financials` | `fiscal_year` | Many : 1 | Single |
| `Cash Flow` | `fiscal_year` | `Annual Financials` | `fiscal_year` | Many : 1 | Single |

### Step 5: Create DAX measures
1. Click **Home → Enter Data** → name the table `_Measures` → click **Load**.
2. Copy each measure from `DAX_Measures_and_Calculated_Columns.dax` into this table.
3. Organize into Display Folders:
   - `01 Financial KPIs`
   - `02 Margin & Ratios`
   - `03 Time Intelligence`
   - `04 Segment Economics`
   - `05 Operational KPIs`

---

## 4. Relational Schema (Star Schema)

```mermaid
erDiagram
    ANNUAL_FINANCIALS ||--o{ QUARTERLY_RESULTS : "fiscal_year"
    ANNUAL_FINANCIALS ||--o{ BALANCE_SHEET : "fiscal_year"
    ANNUAL_FINANCIALS ||--o{ CASH_FLOW : "fiscal_year"
    QUARTERLY_RESULTS ||--|| KEY_RATIOS : "quarter (1:1)"
    QUARTERLY_RESULTS ||--o{ SEGMENT_REVENUE : "quarter (1:N)"
    QUARTERLY_RESULTS ||--o{ SEGMENT_PROFITABILITY : "quarter (1:N)"

    ANNUAL_FINANCIALS {
        string fiscal_year PK
        int quarters_reported
        decimal revenue_from_operations
        decimal adjusted_ebitda
        decimal profit_after_tax
        decimal gross_order_value
    }

    QUARTERLY_RESULTS {
        string quarter PK
        string fiscal_year FK
        int sort_order
        decimal revenue_from_operations
        decimal adjusted_ebitda
        decimal profit_after_tax
        decimal gross_order_value
        decimal total_orders_mn
    }

    KEY_RATIOS {
        string quarter PK
        decimal adj_ebitda_margin_pct
        decimal pat_margin_pct
        decimal blended_take_rate_pct
        decimal consolidated_aov_inr
        decimal revenue_yoy_growth_pct
    }

    SEGMENT_REVENUE {
        string quarter FK
        string segment_name
        decimal segment_revenue_inr_cr
        decimal segment_gov_inr_cr
        decimal take_rate_pct
        decimal revenue_share_of_total_pct
    }

    SEGMENT_PROFITABILITY {
        string quarter FK
        string segment_name
        decimal adjusted_ebitda_inr_cr
        decimal contribution_margin_pct
        decimal ebitda_to_gov_pct
        decimal ebitda_margin_on_revenue_pct
    }

    BALANCE_SHEET {
        string fiscal_year FK
        string line_item
        string category
        decimal amount_inr_cr
    }

    CASH_FLOW {
        string fiscal_year FK
        string line_item
        string category
        decimal amount_inr_cr
    }
```

---

## 5. Dashboard Pages

See `PowerBI_Dashboard_Specification.md` for the full visual layout. The three pages are:

1. **Executive Overview** — Revenue, GOV, EBITDA, PAT, Orders KPI cards + revenue/margin trend chart
2. **Growth & Segments** — Segment revenue mix, Blinkit vs Food GOV, AOV trends, dark store expansion
3. **Profitability & Strategy** — Cost structure trajectories, segment EBITDA, growth-vs-profitability matrix

Screenshots in `Screenshots/` are design reference previews for the intended layout. Build the actual `.pbix` report in Power BI Desktop using the tables and DAX measures above.

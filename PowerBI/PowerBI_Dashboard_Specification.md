# Power BI Dashboard Specification & Design Architecture

## 1. Design System & Consulting Style Guide

To adhere to top-tier management consulting and corporate finance standards (McKinsey, BCG, Morgan Stanley), this Power BI report employs an ultra-clean, data-dense, minimalist executive design.

### Color Palette (Hex Codes):
- **Background**: `#0F172A` (Deep Slate / Dark Mode) or `#F8FAFC` (Crisp Light Theme)
- **Primary Navy / Brand Tone**: `#1E293B` (Cards & Containers)
- **Accent Red / Coral (Eternal Theme)**: `#E23744` (Primary Accents & Food Delivery)
- **Emerald Green (Profitability & Blinkit)**: `#10B981` (Positive growth, Blinkit & EBITDA metrics)
- **Amber / Gold (Hyperpure B2B)**: `#F59E0B` (B2B wholesale metrics)
- **Indigo / Violet (District / Events)**: `#6366F1` (Going-Out & ticketing)
- **Neutral Dark / Text**: `#F1F5F9` (Headings), `#94A3B8` (Subtitles & Meta)

### Typography & Grid:
- **Font Family**: `Segoe UI` / `Inter` / `DIN`
- **Canvas Resolution**: `16:9` Widescreen (`1920 x 1080 px` or `1280 x 720 px`)
- **Card Hierarchy**: 4 to 5 top-level KPI Scorecards with trend badges, followed by primary 2-column comparative analytics.

---

## 2. Dashboard Page Breakdown

### Page 1: Executive Overview Dashboard
**Target Audience**: Board of Directors, C-Suite, Equity Research Analysts.
- **Top KPI Scorecards**:
  - `Total Consolidated Revenue`: ₹5,415 Cr (`+64.7% YoY`)
  - `Gross Order Value (GOV)`: ₹20,140 Cr (`+57.1% YoY`)
  - `Adjusted EBITDA`: ₹422 Cr (`7.8% Margin`, `+₹297 Cr YoY`)
  - `Consolidated Orders`: 292 Million (`+35.8% YoY`)
  - `Consolidated PAT`: ₹290 Cr (`+110% YoY`)
- **Visual 1 (Area / Combo Chart)**: Quarterly Revenue & Adjusted EBITDA Margin (%) Trend (Q1 FY23 – Q3 FY25).
- **Visual 2 (Clustered Bar Chart)**: Total Orders vs Gross Order Value (GOV) Progression.
- **Visual 3 (Waterfall Chart)**: EBITDA Walk from Gross Margin to Overhead Expenses to Net EBITDA.
- **Slicers**: Fiscal Year (`FY23`, `FY24`, `FY25`), Calendar Quarter, Segment filter.

---

### Page 2: Growth & Segments Dashboard
**Target Audience**: Business Unit Heads, Strategy Leaders, Growth Product Managers.
- **Top KPI Scorecards**:
  - `Blinkit Quarterly GOV`: ₹7,815 Cr (`+121% YoY`)
  - `Blinkit Dark Store Network`: 1,004 Stores (`+478 stores YoY`)
  - `Food Delivery Quarterly GOV`: ₹10,320 Cr (`+21.6% YoY`)
  - `Hyperpure B2B Revenue`: ₹1,660 Cr (`+93.2% YoY`)
- **Visual 1 (100% Stacked Bar Chart)**: Revenue Mix Evolution (Food Delivery vs Blinkit vs Hyperpure vs Going-Out).
- **Visual 2 (Dual-Axis Line Chart)**: Blinkit Dark Store Count vs Store Throughput (GOV / Store / Day in Lakhs).
- **Visual 3 (Scatter Plot / Quadrant)**: Segment Growth (%) vs Contribution Margin (%).
- **Visual 4 (Table / Matrix)**: Segment Scorecard with Take Rate %, Contribution Margin %, and YoY Growth.

---

### Page 3: Profitability & Strategy Dashboard
**Target Audience**: CFO, FP&A Directors, Corporate Development & M&A.
- **Top KPI Scorecards**:
  - `Adj. EBITDA Margin`: 7.8% (`+729 bps vs Q1 FY23`)
  - `Employee Cost % of Revenue`: 12.6% (`-1,307 bps operating leverage`)
  - `Marketing Cost % of Revenue`: 9.4% (`-1,201 bps customer acquisition leverage`)
  - `Delivery Cost % of Revenue`: 33.8% (`Optimized network density`)
- **Visual 1 (Line Chart with Reference Line)**: Cost Structure Trajectory (% of Revenue over 11 quarters).
- **Visual 2 (Grouped Column Chart)**: Segment Adjusted EBITDA Contribution (Food Delivery Cash Flow vs Blinkit/Hyperpure Capex).
- **Visual 3 (Strategic Growth-Profitability Matrix)**: Bubble chart mapping Segment Scale (GOV Bubble size) vs Growth Rate (Y-axis) vs Profitability % (X-axis).
- **Interactive Tooltips**: Detailed quarterly unit economics per dark store and order when hovering over any quarter.

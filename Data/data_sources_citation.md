# Data Sources & Methodology Citations

## 1. Overview
All data compiled in this project represents the historical financial and operational performance of **Eternal Limited** (formerly **Zomato Limited**, BSE: 543320, NSE: ZOMATO), spanning **Q1 FY23 (Quarter ended June 30, 2022) to Q3 FY25 (Quarter ended December 31, 2024)**.

---

## 2. Primary Public Sources

| Document Type | Publishing Entity | Regulatory Filings / URLs | Description |
| :--- | :--- | :--- | :--- |
| **Quarterly Shareholder Letters** | Eternal / Zomato Investor Relations | [bseindia.com](https://www.bseindia.com) / [nseindia.com](https://www.nseindia.com) | Operating metrics, segment-wise GOV, dark store counts, MTUs, contribution margins. |
| **Audited Financial Results** | Statutory Auditors (Deloitte Haskins & Sells) | SEBI (LODR) Regulations 2015 Submissions | Consolidated Statement of Profit & Loss, Balance Sheet, Cash Flow disclosures. |
| **Annual Reports (FY22, FY23, FY24)** | Eternal Limited Board of Directors | BSE / NSE Corporate Announcements | Consolidated revenues, segment notes, corporate restructuring, ESOP costs. |
| **Investor Presentation Decks** | Eternal Executive Management | Quarterly Earnings Webcasts & PPTs | Strategic updates on Blinkit expansion, Hyperpure warehouse scaling, District ticketing platform. |

---

## 3. Metrics Definitions & Methodologies

### A. Gross Order Value (GOV)
- **Definition**: Total monetary value of all orders placed on the platform across Food Delivery and Quick Commerce (Blinkit), inclusive of taxes, delivery charges, customer packaging fees, and restaurant/merchant discounts funded by partners.
- **Formula**: $\text{GOV} = \sum (\text{Item Values} + \text{Taxes} + \text{Customer Delivery Fees} + \text{Platform Fees})$.

### B. Segment Revenue & Take Rate
- **Food Delivery Revenue**: Platform commission from restaurants + delivery fee charged to customers + platform fees + ad revenue from restaurant ads.
- **Quick Commerce (Blinkit) Revenue**: Commission on merchant sales + customer delivery charges + handling charges + warehousing/ad monetization fees.
- **Hyperpure (B2B) Revenue**: 100% principal merchandise value delivered directly to HoReCa (Hotel, Restaurant, Catering) clients.
- **Take Rate (%)**: $\frac{\text{Segment Revenue}}{\text{Segment GOV}} \times 100$.

### C. Contribution Margin & Adjusted EBITDA
- **Contribution Margin (%)**: Defined as $\frac{\text{Contribution Profit}}{\text{Segment GOV}} \times 100$, where Contribution Profit equals Revenue minus variable delivery partner payouts, payment gateway costs, customer support, and customer discounts.
- **Adjusted EBITDA**: Operating EBITDA before non-cash ESOP (Employee Stock Option) expense and rental accounting impacts (Ind AS 116 adjustments).

---

## 4. Integrity & Quality Assurance
- Figures are verified against BSE / NSE corporate filings.
- Segment boundaries reflect the reorganization post-Blinkit acquisition in August 2022 and District entertainment platform carve-out.
- No synthetic or fabricated data points are introduced; derived metrics are strictly mathematical transformations documented in the SQL queries and Excel formula sheets.

# SQL Financial & Growth Analysis - Query Execution & Results

This document presents the SQL query results executed against the relational schema for **Eternal Limited**.

---

## 1. Topline Revenue & Profitability Trend
**Query Objective**: Analyze consolidated revenue, expenses, Adjusted EBITDA, and PAT progression from Q1 FY23 to Q3 FY25.

### Results:
| quarter | fiscal_year | revenue_cr | expenses_cr | adj_ebitda_cr | net_profit_cr |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Q1 FY23** | FY23 | 1,414.00 | 1,768.00 | -150.00 | -186.00 |
| **Q2 FY23** | FY23 | 1,661.00 | 1,911.00 | -60.00 | -251.00 |
| **Q3 FY23** | FY23 | 1,948.00 | 2,281.00 | -265.00 | -347.00 |
| **Q4 FY23** | FY23 | 2,056.00 | 2,249.00 | -175.00 | -188.00 |
| **Q1 FY24** | FY24 | 2,416.00 | 2,421.00 | **+12.00** | **+2.00** |
| **Q2 FY24** | FY24 | 2,848.00 | 2,827.00 | 41.00 | 36.00 |
| **Q3 FY24** | FY24 | 3,288.00 | 3,184.00 | 125.00 | 138.00 |
| **Q4 FY24** | FY24 | 3,562.00 | 3,417.00 | 194.00 | 175.00 |
| **Q1 FY25** | FY25 | 4,206.00 | 3,834.00 | 299.00 | 253.00 |
| **Q2 FY25** | FY25 | 4,799.00 | 4,411.00 | 330.00 | 176.00 |
| **Q3 FY25** | FY25 | **5,415.00** | 5,050.00 | **422.00** | **290.00** |

**Analytical Takeaway**: Q1 FY24 marked the pivotal inflection point where Eternal achieved positive Adjusted EBITDA (₹12 Cr) and Net Profit (₹2 Cr). By Q3 FY25, quarterly revenue surpassed ₹5,400 Cr with Adjusted EBITDA expanding to ₹422 Cr.

---

## 2. Margin Analysis & Operating Leverage
**Query Objective**: Compute EBITDA margin % and PAT margin % to quantify operating efficiency.

### Results:
| quarter | revenue_operations_inr_cr | adj_ebitda_margin_pct | pat_margin_pct |
| :--- | :--- | :--- | :--- |
| **Q1 FY23** | 1,414.00 | -10.61% | -13.15% |
| **Q2 FY23** | 1,661.00 | -3.61% | -15.11% |
| **Q3 FY23** | 1,948.00 | -13.60% | -17.81% |
| **Q4 FY23** | 2,056.00 | -8.51% | -9.14% |
| **Q1 FY24** | 2,416.00 | 0.50% | 0.08% |
| **Q2 FY24** | 2,848.00 | 1.44% | 1.26% |
| **Q3 FY24** | 3,288.00 | 3.80% | 4.20% |
| **Q4 FY24** | 3,562.00 | 5.45% | 4.91% |
| **Q1 FY25** | 4,206.00 | 7.11% | 6.02% |
| **Q2 FY25** | 4,799.00 | 6.88% | 3.67% |
| **Q3 FY25** | 5,415.00 | **7.79%** | **5.36%** |

**Analytical Takeaway**: Adjusted EBITDA margin expanded by **+1,840 bps** (from -10.61% in Q1 FY23 to 7.79% in Q3 FY25), driven by fixed cost dilution and rapid monetization improvements.

---

## 3. Cost Structure Breakdown (% of Revenue)
**Query Objective**: Evaluate operating leverage across delivery, employee, and marketing expenses.

### Results:
| quarter | revenue_cr | delivery_cost_pct | employee_cost_pct | marketing_cost_pct | other_cost_pct |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Q1 FY23** | 1,414.00 | 38.83% | 25.67% | 21.43% | 39.11% |
| **Q1 FY24** | 2,416.00 | 34.44% | 13.99% | 15.52% | 36.26% |
| **Q1 FY25** | 4,206.00 | 32.57% | 12.43% | 9.42% | 36.73% |
| **Q3 FY25** | 5,415.00 | **33.83%** | **12.60%** | **9.42%** | **37.41%** |

**Analytical Takeaway**:
- **Marketing Costs**: Declined from **21.4%** to **9.4%** of revenue, showing formidable brand power and organic habituation.
- **Employee Costs**: Halved from **25.7%** to **12.6%**, reflecting tech-driven productivity scaling.

---

## 4. Segment Revenue Comparison (Pivoted View)
**Query Objective**: Measure revenue diversification across core businesses.

### Results:
| quarter | food_delivery_rev_cr | blinkit_rev_cr | hyperpure_rev_cr | going_out_rev_cr | total_rev_cr |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Q1 FY23** | 1,172.00 | 164.00 | 273.00 | 42.00 | 1,651.00 |
| **Q1 FY24** | 1,499.00 | 384.00 | 617.00 | 64.00 | 2,564.00 |
| **Q4 FY24** | 1,739.00 | 769.00 | 951.00 | 103.00 | 3,562.00 |
| **Q3 FY25** | **2,138.00** | **1,412.00** | **1,660.00** | **205.00** | **5,415.00** |

**Analytical Takeaway**: Food delivery represented **83%** of revenue in Q1 FY23, but declined to **39.5%** by Q3 FY25 as Blinkit (26.1%) and Hyperpure (30.7%) scaled exponentially.

---

## 5. Blinkit Quick Commerce Operational Scaling
**Query Objective**: Monitor dark store network growth, throughput per store, and profitability milestones.

### Results:
| quarter | blinkit_gov_cr | blinkit_orders_mn | blinkit_aov_inr | dark_stores | avg_store_gov_per_day | contribution_margin | blinkit_ebitda_cr |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Q1 FY23** | 1,186.00 | 22.20 | ₹534 | 370 | ₹5.80 Lakh | -17.30% | -₹133.00 Cr |
| **Q1 FY24** | 2,144.00 | 36.80 | ₹582 | 383 | ₹8.10 Lakh | -0.60% | -₹19.00 Cr |
| **Q4 FY24** | 4,027.00 | 64.60 | ₹623 | 526 | ₹10.60 Lakh | +3.90% | -₹37.00 Cr |
| **Q3 FY25** | **7,815.00** | **110.10** | **₹710** | **1,004** | **₹12.40 Lakh** | **+4.60%** | **+₹22.00 Cr** |

**Analytical Takeaway**: Blinkit achieved a major strategic milestone in Q3 FY25 by crossing **1,000 dark stores**, generating **₹12.4 Lakh GOV per store per day**, and turning Adjusted EBITDA positive (+₹22 Cr).

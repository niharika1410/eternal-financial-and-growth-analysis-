-- ============================================================================
-- Project: Eternal Financial & Growth Analysis
-- Script: 03_basic_financial_analysis_queries.sql
-- Description: Beginner-friendly SQL queries performing core financial analysis
--              including margins, expense structures, profitability bridges,
--              and annual summaries.
-- Concepts Covered: SELECT, WHERE, ORDER BY, GROUP BY, SUM, AVG, COUNT, CASE WHEN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Query 1: Topline Revenue & Profitability Trend Overview
-- Objective: View quarterly revenue, expenses, EBITDA, and PAT with chronological ordering.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    p.fiscal_year,
    f.revenue_operations_inr_cr AS revenue_cr,
    f.total_expenses_inr_cr AS expenses_cr,
    f.adjusted_ebitda_inr_cr AS adj_ebitda_cr,
    f.pat_inr_cr AS net_profit_cr
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 2: Margin Analysis (EBITDA Margin % & PAT Margin %)
-- Objective: Compute percentage margins to evaluate operating leverage.
-- Formula: (Metric / Revenue) * 100
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    f.revenue_operations_inr_cr,
    ROUND((f.adjusted_ebitda_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS adj_ebitda_margin_pct,
    ROUND((f.pat_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS pat_margin_pct
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 3: Profitability Status Classification (CASE WHEN)
-- Objective: Classify each quarter into Loss-Making, Breakeven, or Profitable.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    f.revenue_operations_inr_cr,
    f.adjusted_ebitda_inr_cr,
    f.pat_inr_cr,
    CASE 
        WHEN f.pat_inr_cr > 100 THEN 'High Profitability (>100 Cr)'
        WHEN f.pat_inr_cr > 0 THEN 'Moderate Profitability (0-100 Cr)'
        WHEN f.pat_inr_cr BETWEEN -50 AND 0 THEN 'Near Breakeven'
        ELSE 'Loss Making'
    END AS profitability_status
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 4: Cost Structure Breakdown as % of Revenue
-- Objective: Track how major cost components evolved relative to revenue.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    f.revenue_operations_inr_cr,
    ROUND((f.delivery_fulfillment_exp_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS delivery_cost_pct,
    ROUND((f.employee_benefits_exp_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS employee_cost_pct,
    ROUND((f.ad_sales_promotion_exp_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS marketing_cost_pct,
    ROUND((f.other_expenses_inr_cr / f.revenue_operations_inr_cr) * 100, 2) AS other_cost_pct
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 5: Annual Financial Aggregations (GROUP BY, SUM, AVG, COUNT)
-- Objective: Calculate full-year financial totals and averages by Fiscal Year.
-- ----------------------------------------------------------------------------
SELECT 
    p.fiscal_year,
    COUNT(f.financial_id) AS total_quarters_reported,
    SUM(f.revenue_operations_inr_cr) AS total_annual_revenue_cr,
    SUM(f.total_expenses_inr_cr) AS total_annual_expenses_cr,
    SUM(f.adjusted_ebitda_inr_cr) AS total_annual_adj_ebitda_cr,
    SUM(f.pat_inr_cr) AS total_annual_pat_cr,
    ROUND(AVG(f.revenue_operations_inr_cr), 2) AS avg_quarterly_revenue_cr,
    ROUND((SUM(f.adjusted_ebitda_inr_cr) / SUM(f.revenue_operations_inr_cr)) * 100, 2) AS annual_ebitda_margin_pct
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
GROUP BY p.fiscal_year
ORDER BY p.fiscal_year ASC;

-- ----------------------------------------------------------------------------
-- Query 6: Identifying Peak and Trough Periods (WHERE & Subqueries / Extremes)
-- Objective: Find the quarter with highest revenue, highest profit, and biggest loss.
-- ----------------------------------------------------------------------------
SELECT 
    'Highest Revenue Quarter' AS milestone,
    p.quarter,
    f.revenue_operations_inr_cr AS metric_value
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
WHERE f.revenue_operations_inr_cr = (SELECT MAX(revenue_operations_inr_cr) FROM fact_financials)

UNION ALL

SELECT 
    'Highest PAT Quarter' AS milestone,
    p.quarter,
    f.pat_inr_cr AS metric_value
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
WHERE f.pat_inr_cr = (SELECT MAX(pat_inr_cr) FROM fact_financials)

UNION ALL

SELECT 
    'Deepest Loss Quarter' AS milestone,
    p.quarter,
    f.pat_inr_cr AS metric_value
FROM fact_financials f
JOIN dim_period p ON f.period_id = p.period_id
WHERE f.pat_inr_cr = (SELECT MIN(pat_inr_cr) FROM fact_financials);

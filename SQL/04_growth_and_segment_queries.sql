-- ============================================================================
-- Project: Eternal Financial & Growth Analysis
-- Script: 04_growth_and_segment_queries.sql
-- Description: SQL queries for growth, operational unit economics,
--              and segment comparisons across Food Delivery, Blinkit, and Hyperpure.
-- Concepts Covered: Multi-table JOINs, GROUP BY, Aggregate Filters (HAVING),
--                   Self-joins / Lag Window functions, Take Rate calculations
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Query 1: Segment Revenue Contribution & Mix by Quarter
-- Objective: Compare revenue across all 4 operating segments.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    s.segment_name,
    s.segment_revenue_inr_cr,
    s.segment_gov_inr_cr,
    s.adjusted_ebitda_inr_cr,
    s.contribution_margin_pct,
    s.take_rate_pct
FROM fact_segment_performance s
JOIN dim_period p ON s.period_id = p.period_id
ORDER BY p.quarter_order ASC, s.segment_revenue_inr_cr DESC;

-- ----------------------------------------------------------------------------
-- Query 2: Segment Revenue Pivoted Summary
-- Objective: View quarterly revenues side-by-side using CASE WHEN.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    SUM(CASE WHEN s.segment_name = 'Food Delivery' THEN s.segment_revenue_inr_cr ELSE 0 END) AS food_delivery_rev_cr,
    SUM(CASE WHEN s.segment_name = 'Quick Commerce (Blinkit)' THEN s.segment_revenue_inr_cr ELSE 0 END) AS blinkit_rev_cr,
    SUM(CASE WHEN s.segment_name = 'Hyperpure (B2B)' THEN s.segment_revenue_inr_cr ELSE 0 END) AS hyperpure_rev_cr,
    SUM(CASE WHEN s.segment_name = 'Going-Out & Others' THEN s.segment_revenue_inr_cr ELSE 0 END) AS going_out_rev_cr,
    SUM(s.segment_revenue_inr_cr) AS total_segment_revenue_cr
FROM fact_segment_performance s
JOIN dim_period p ON s.period_id = p.period_id
GROUP BY p.quarter, p.quarter_order
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 3: Blinkit (Quick Commerce) Scaling & Store Efficiency
-- Objective: Track dark store expansion, GOV growth, and store throughput.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    k.blinkit_gov_cr,
    k.blinkit_orders_mn,
    k.blinkit_aov_inr,
    k.blinkit_dark_stores,
    k.blinkit_avg_gov_per_store_day_lakhs AS avg_store_gov_per_day_lakhs,
    s.contribution_margin_pct,
    s.adjusted_ebitda_inr_cr AS blinkit_ebitda_cr
FROM fact_operational_kpis k
JOIN dim_period p ON k.period_id = p.period_id
JOIN fact_segment_performance s ON k.period_id = s.period_id AND s.segment_name = 'Quick Commerce (Blinkit)'
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 4: Food Delivery vs Quick Commerce GOV Comparison
-- Objective: Evaluate how Blinkit is catching up to Food Delivery in scale.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    k.food_delivery_gov_cr,
    k.blinkit_gov_cr,
    ROUND((k.blinkit_gov_cr / k.food_delivery_gov_cr) * 100, 2) AS blinkit_as_pct_of_food_gov,
    k.food_delivery_orders_mn,
    k.blinkit_orders_mn,
    k.food_delivery_aov_inr,
    k.blinkit_aov_inr
FROM fact_operational_kpis k
JOIN dim_period p ON k.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 5: Hyperpure B2B Supplies Growth & Merchant Scaling
-- Objective: Measure restaurant partner adoption and supply chain revenue.
-- ----------------------------------------------------------------------------
SELECT 
    p.quarter,
    k.hyperpure_revenue_cr,
    k.hyperpure_billed_merchants,
    ROUND((k.hyperpure_revenue_cr * 10000000.0) / k.hyperpure_billed_merchants, 2) AS avg_revenue_per_merchant_inr
FROM fact_operational_kpis k
JOIN dim_period p ON k.period_id = p.period_id
ORDER BY p.quarter_order ASC;

-- ----------------------------------------------------------------------------
-- Query 6: Year-over-Year (YoY) Growth Analysis Using Self-Join
-- Objective: Calculate YoY growth rate (%) for Revenue and GOV across comparable quarters.
-- ----------------------------------------------------------------------------
SELECT 
    curr_p.quarter AS current_quarter,
    prev_p.quarter AS prior_year_quarter,
    curr_f.revenue_operations_inr_cr AS current_revenue_cr,
    prev_f.revenue_operations_inr_cr AS prior_revenue_cr,
    ROUND(((curr_f.revenue_operations_inr_cr - prev_f.revenue_operations_inr_cr) / prev_f.revenue_operations_inr_cr) * 100, 2) AS revenue_yoy_growth_pct,
    curr_f.gov_total_inr_cr AS current_gov_cr,
    prev_f.gov_total_inr_cr AS prior_gov_cr,
    ROUND(((curr_f.gov_total_inr_cr - prev_f.gov_total_inr_cr) / prev_f.gov_total_inr_cr) * 100, 2) AS gov_yoy_growth_pct
FROM fact_financials curr_f
JOIN dim_period curr_p ON curr_f.period_id = curr_p.period_id
JOIN dim_period prev_p ON curr_p.quarter_order = prev_p.quarter_order + 4
JOIN fact_financials prev_f ON prev_p.period_id = prev_f.period_id
ORDER BY curr_p.quarter_order ASC;

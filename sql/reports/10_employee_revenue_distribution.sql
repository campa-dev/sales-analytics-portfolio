/*
===============================================================================
Report 10: Employee Revenue Distribution Analysis
===============================================================================
Business Question:
    How is total revenue distributed across Northwind's sales employees?

Business Objective:
    Analyze employee revenue contribution to identify high-impact sales
    representatives, understand revenue concentration across the sales team,
    and determine how quickly company revenue accumulates among the highest
    revenue-generating employees.

Report Grain:
    One row per employee.

Data Sources:
    - sales_reporting (Reusable reporting model)
    - employees

Business Metrics:
    - Total Revenue
    - Revenue Percentage of Total
    - Revenue Rank
    - Cumulative Revenue
    - Cumulative Revenue Percentage

Business Rules:
    - Revenue is calculated after discounts using the sales_reporting model.
    - Revenue Percentage of Total represents each employee's contribution to
      total company revenue.
    - Employees are ranked by Total Revenue using DENSE_RANK().
    - Cumulative Revenue represents the running total of revenue based on
      employees ranked by Total Revenue.
    - Cumulative Revenue Percentage represents the cumulative contribution
      of employees to total company revenue.
===============================================================================
*/
WITH employee_revenue_distribution AS (

    SELECT
        employee_id,
        SUM(revenue) AS total_revenue
    
    FROM sales_reporting

    GROUP BY employee_id

)

SELECT

    CONCAT(
        e.first_name, ' ', e.last_name
    ) AS employee_name,
    
    total_revenue,

    ROUND(
        total_revenue / SUM(total_revenue) OVER () * 100,
        2
    ) AS revenue_percentage_of_total,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,

    SUM(total_revenue) OVER (
        ORDER BY total_revenue DESC
    ) AS cumulative_revenue,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY total_revenue DESC
        )
        / SUM(total_revenue) OVER () * 100,
        2
    ) AS cumulative_revenue_percentage

FROM employee_revenue_distribution erd

INNER JOIN employees e
    ON e.employee_id = erd.employee_id

ORDER BY total_revenue DESC;
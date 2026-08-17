/*
===============================================================================
Report 10: Employee Revenue Distribution Analysis
===============================================================================
Business Question:
    How is total revenue distributed across Northwind's sales employees?

Business Context:
    Understanding how revenue is distributed across employees helps
    management identify the company's highest revenue contributors and
    determine whether overall sales are concentrated among a small number of
    sales representatives. This information supports performance evaluation,
    workforce planning, and sales management decisions.

Report Grain:
    One row per employee.

KPIs:
    - Total Revenue
    - Revenue Percentage of Total
    - Revenue Rank
    - Cumulative Revenue
    - Cumulative Revenue Percentage

Data Source:
    - sales_reporting
    - employees

Methodology:
    This report uses the reusable sales_reporting view to aggregate
    historical revenue by employee. Revenue percentage is calculated as
    each employee's contribution to total company revenue. Employees are
    ranked by total revenue using DENSE_RANK(), while cumulative revenue
    and cumulative revenue percentage are calculated using window functions
    to show how revenue accumulates across employees ranked by revenue.

SQL Concepts Used:
    - SQL Views
    - Common Table Expressions (CTEs)
    - Aggregate Functions
    - INNER JOIN
    - Window Functions
    - DENSE_RANK()
    - SUM() OVER()
    - ROUND()
    - CONCAT()
    - ORDER BY

Key Findings:
    - Revenue contribution varies across employees, with some sales
      representatives contributing a larger share of total company revenue.
    - Revenue percentage of total identifies each employee's individual
      contribution to overall company sales.
    - Cumulative revenue percentage helps identify how quickly total company
      revenue accumulates among the highest-performing employees.
    - Revenue concentration provides additional context for evaluating
      employee performance and understanding the distribution of sales
      responsibility across the team.

Business Value:
    This report helps stakeholders understand revenue concentration across
    the sales team, identify high-impact employees, support workforce and
    performance planning, and provide a foundation for evaluating sales
    dependency on individual representatives.

Limitations:
    - Analysis is based on historical sales only.
    - Employee salaries, commissions, and profitability are not considered.
    - Sales targets and quotas are not included.
    - Employee territories and customer assignments are not considered.

Next Steps:
    - Analyze employee revenue distribution by product category.
    - Compare revenue contribution across geographic regions.
    - Perform Pareto (80/20) analysis on employee revenue.
    - Develop executive dashboards using the reusable reporting model.
===============================================================================
*/
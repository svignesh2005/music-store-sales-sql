
WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM invoice_date)::INT AS sales_year,
        COUNT(invoice_id) AS total_invoices,
        SUM(total) AS total_revenue,
        AVG(total) AS average_invoice
    FROM invoice
    GROUP BY EXTRACT(YEAR FROM invoice_date)
),
sales_comparison AS (
    SELECT
        sales_year,
        total_invoices,
        total_revenue,
        average_invoice,
        LAG(total_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue
    FROM yearly_sales
)
SELECT
    sales_year,
    total_invoices,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(average_invoice, 2) AS average_invoice,
    ROUND(previous_year_revenue, 2) AS previous_year_revenue,
    ROUND(
        (total_revenue - previous_year_revenue)
        / NULLIF(previous_year_revenue, 0) * 100,
        2
    ) AS revenue_growth_percentage
FROM sales_comparison
ORDER BY sales_year;

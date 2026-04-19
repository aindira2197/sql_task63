SELECT 
  DATE_TRUNC('month', o.order_date) AS cohort_month,
  EXTRACT(YEAR FROM o.order_date) AS cohort_year,
  COUNT(DISTINCT o.customer_id) AS num_customers,
  SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '1 month') THEN 1 ELSE 0 END) AS retained_month1,
  SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '2 month') THEN 1 ELSE 0 END) AS retained_month2,
  SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '3 month') THEN 1 ELSE 0 END) AS retained_month3,
  AVG(o.order_total) AS avg_order_value,
  SUM(o.order_total) AS total_revenue
FROM 
  orders o
WHERE 
  o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
GROUP BY 
  cohort_month, cohort_year
ORDER BY 
  cohort_month, cohort_year;

SELECT 
  c.cohort_month, 
  c.cohort_year, 
  c.num_customers, 
  c.retained_month1, 
  c.retained_month2, 
  c.retained_month3, 
  c.avg_order_value, 
  c.total_revenue,
  LAG(c.num_customers) OVER (ORDER BY c.cohort_month) AS prev_month_customers,
  LAG(c.retained_month1) OVER (ORDER BY c.cohort_month) AS prev_month_retained1,
  LAG(c.retained_month2) OVER (ORDER BY c.cohort_month) AS prev_month_retained2,
  LAG(c.retained_month3) OVER (ORDER BY c.cohort_month) AS prev_month_retained3
FROM 
  (
    SELECT 
      DATE_TRUNC('month', o.order_date) AS cohort_month,
      EXTRACT(YEAR FROM o.order_date) AS cohort_year,
      COUNT(DISTINCT o.customer_id) AS num_customers,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '1 month') THEN 1 ELSE 0 END) AS retained_month1,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '2 month') THEN 1 ELSE 0 END) AS retained_month2,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '3 month') THEN 1 ELSE 0 END) AS retained_month3,
      AVG(o.order_total) AS avg_order_value,
      SUM(o.order_total) AS total_revenue
    FROM 
      orders o
    WHERE 
      o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
    GROUP BY 
      cohort_month, cohort_year
  ) c
ORDER BY 
  c.cohort_month, c.cohort_year;

SELECT 
  c.cohort_month, 
  c.cohort_year, 
  c.num_customers, 
  c.retained_month1, 
  c.retained_month2, 
  c.retained_month3, 
  c.avg_order_value, 
  c.total_revenue,
  LEAD(c.num_customers) OVER (ORDER BY c.cohort_month) AS next_month_customers,
  LEAD(c.retained_month1) OVER (ORDER BY c.cohort_month) AS next_month_retained1,
  LEAD(c.retained_month2) OVER (ORDER BY c.cohort_month) AS next_month_retained2,
  LEAD(c.retained_month3) OVER (ORDER BY c.cohort_month) AS next_month_retained3
FROM 
  (
    SELECT 
      DATE_TRUNC('month', o.order_date) AS cohort_month,
      EXTRACT(YEAR FROM o.order_date) AS cohort_year,
      COUNT(DISTINCT o.customer_id) AS num_customers,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '1 month') THEN 1 ELSE 0 END) AS retained_month1,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '2 month') THEN 1 ELSE 0 END) AS retained_month2,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '3 month') THEN 1 ELSE 0 END) AS retained_month3,
      AVG(o.order_total) AS avg_order_value,
      SUM(o.order_total) AS total_revenue
    FROM 
      orders o
    WHERE 
      o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
    GROUP BY 
      cohort_month, cohort_year
  ) c
ORDER BY 
  c.cohort_month, c.cohort_year;

SELECT 
  EXTRACT(YEAR FROM o.order_date) AS order_year,
  EXTRACT(MONTH FROM o.order_date) AS order_month,
  COUNT(DISTINCT o.customer_id) AS num_customers,
  SUM(o.order_total) AS total_revenue
FROM 
  orders o
WHERE 
  o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
GROUP BY 
  order_year, order_month
ORDER BY 
  order_year, order_month;

SELECT 
  c.cohort_month, 
  c.cohort_year, 
  c.num_customers, 
  c.retained_month1, 
  c.retained_month2, 
  c.retained_month3, 
  c.avg_order_value, 
  c.total_revenue,
  ROW_NUMBER() OVER (ORDER BY c.cohort_month) AS row_num
FROM 
  (
    SELECT 
      DATE_TRUNC('month', o.order_date) AS cohort_month,
      EXTRACT(YEAR FROM o.order_date) AS cohort_year,
      COUNT(DISTINCT o.customer_id) AS num_customers,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '1 month') THEN 1 ELSE 0 END) AS retained_month1,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '2 month') THEN 1 ELSE 0 END) AS retained_month2,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '3 month') THEN 1 ELSE 0 END) AS retained_month3,
      AVG(o.order_total) AS avg_order_value,
      SUM(o.order_total) AS total_revenue
    FROM 
      orders o
    WHERE 
      o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
    GROUP BY 
      cohort_month, cohort_year
  ) c
ORDER BY 
  c.cohort_month, c.cohort_year;

SELECT 
  c.cohort_month, 
  c.cohort_year, 
  c.num_customers, 
  c.retained_month1, 
  c.retained_month2, 
  c.retained_month3, 
  c.avg_order_value, 
  c.total_revenue,
  RANK() OVER (ORDER BY c.cohort_month) AS rank
FROM 
  (
    SELECT 
      DATE_TRUNC('month', o.order_date) AS cohort_month,
      EXTRACT(YEAR FROM o.order_date) AS cohort_year,
      COUNT(DISTINCT o.customer_id) AS num_customers,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '1 month') THEN 1 ELSE 0 END) AS retained_month1,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '2 month') THEN 1 ELSE 0 END) AS retained_month2,
      SUM(CASE WHEN o.order_date <= (o.order_date + INTERVAL '3 month') THEN 1 ELSE 0 END) AS retained_month3,
      AVG(o.order_total) AS avg_order_value,
      SUM(o.order_total) AS total_revenue
    FROM 
      orders o
    WHERE 
      o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
    GROUP BY 
      cohort_month, cohort_year
  ) c
ORDER BY 
  c.cohort_month, c.cohort_year;

SELECT 
  EXTRACT(YEAR FROM o.order_date) AS order_year,
  EXTRACT(MONTH FROM o.order_date) AS order_month,
  COUNT(DISTINCT o.customer_id) AS num_customers,
  SUM(o.order_total) AS total_revenue,
  PERCENT_RANK() OVER (ORDER BY SUM(o.order_total)) AS percent_rank
FROM 
  orders o
WHERE 
  o.order_date >= '2020-01-01' AND o.order_date < '2021-01-01'
GROUP BY 
  order_year, order_month
ORDER BY 
  order_year, order_month;
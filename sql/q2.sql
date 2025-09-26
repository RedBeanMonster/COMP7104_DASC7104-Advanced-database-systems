SELECT 
    STRFTIME('%Y', release_date) AS year,
    SUM(budget) AS total_budget,
    SUM(revenue) AS total_revenue
FROM movies
WHERE budget IS NOT NULL 
    AND budget > 0
    AND release_date IS NOT NULL
GROUP BY year
ORDER BY year ASC
LIMIT 10;
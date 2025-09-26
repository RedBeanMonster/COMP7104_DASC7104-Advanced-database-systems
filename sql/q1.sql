SELECT 
    MIN(STRFTIME('%Y', release_date)) AS min_release_year,
    MAX(STRFTIME('%Y', release_date)) AS max_release_year,
    MIN(popularity) AS min_popularity,
    MAX(popularity) AS max_popularity,
    ROUND(AVG(popularity), 2) AS avg_popularity,
    MIN(budget) AS min_budget,
    MAX(budget) AS max_budget,
    ROUND(AVG(budget), 2) AS avg_budget,
    MIN(revenue) AS min_revenue,
    MAX(revenue) AS max_revenue,
    ROUND(AVG(revenue), 2) AS avg_revenue
FROM movies;
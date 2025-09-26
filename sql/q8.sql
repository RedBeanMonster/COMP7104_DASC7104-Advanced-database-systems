WITH top_years AS (
    SELECT 
        STRFTIME('%Y', release_date) AS year,
        SUM(revenue) AS total_revenue
    FROM movies
    WHERE release_date IS NOT NULL
    GROUP BY year
    ORDER BY total_revenue DESC
    LIMIT 10
),
director_movie_counts AS (
    SELECT
        STRFTIME('%Y', m.release_date) AS year,
        m.director_id,
        d.name AS director_name,
        COUNT(*) AS movie_count
    FROM movies m
    JOIN directors d ON m.director_id = d.id
    WHERE STRFTIME('%Y', m.release_date) IN (SELECT year FROM top_years)
    GROUP BY STRFTIME('%Y', m.release_date), m.director_id
),
ranked_directors AS (
    SELECT
        year,
        director_id,
        director_name,
        movie_count,
        RANK() OVER (PARTITION BY year ORDER BY movie_count DESC) AS rank
    FROM director_movie_counts
)
SELECT
    movie_count AS nb_movies,
    director_id AS id,
    director_name AS name,
    year as y 
FROM ranked_directors
WHERE rank = 1
ORDER BY year;
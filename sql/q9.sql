WITH yearly_stats AS (
    SELECT 
        STRFTIME('%Y', m.release_date) AS year,
        COUNT(*) AS total_movies,
        SUM(CASE WHEN d.gender = 1 THEN 1 ELSE 0 END) AS female_directed_movies
    FROM movies m
    JOIN directors d ON m.director_id = d.id
    WHERE m.release_date IS NOT NULL
    GROUP BY STRFTIME('%Y', m.release_date)
)
SELECT 
    
    ROUND((female_directed_movies * 100) / total_movies) AS percentage,
    year
FROM yearly_stats
ORDER BY year DESC;
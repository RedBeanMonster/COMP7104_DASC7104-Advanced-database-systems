SELECT 
    COUNT(*) AS movie_count,
    (popularity / 10) * 10 AS popularity_bin
FROM movies
WHERE popularity IS NOT NULL
GROUP BY popularity_bin
ORDER BY popularity_bin DESC;
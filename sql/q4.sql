SELECT 
    COUNT(*) AS nb_directors,
    (nb_movies / 10) * 10 AS nb_directed_bin
FROM (
    SELECT
        m.director_id,
        COUNT(*) AS nb_movies
    FROM movies AS m 
    GROUP BY m.director_id
)
GROUP BY nb_directed_bin
ORDER BY nb_directed_bin DESC;

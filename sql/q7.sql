SELECT 
    d.id AS id, 
    d.name AS name, 
    COALESCE(sub.nb_movies, 0) AS nb_movies
FROM directors d
LEFT JOIN (
    SELECT m.director_id, COUNT(*) AS nb_movies 
    FROM movies AS m 
    WHERE m.release_date > '2000-12-31'
    GROUP BY m.director_id
)sub 
ON d.id = sub.director_id
WHERE d.name LIKE 'Martin%' 
GROUP BY d.id, d.name
ORDER BY nb_movies DESC, d.id ASC;
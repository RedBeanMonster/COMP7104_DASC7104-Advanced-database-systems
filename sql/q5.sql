SELECT 
    d.id AS id, 
    d.name AS name, 
    (MAX(CAST(STRFTIME('%Y', m.release_date) AS INTEGER)) - 
     MIN(CAST(STRFTIME('%Y', m.release_date) AS INTEGER))) AS lifespan
FROM directors d
JOIN movies m ON d.id = m.director_id
WHERE m.release_date IS NOT NULL
GROUP BY d.id, d.name
ORDER BY lifespan DESC, d.id ASC
LIMIT 3;
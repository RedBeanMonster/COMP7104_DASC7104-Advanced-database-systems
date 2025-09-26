SELECT 
    (revenue * 100)/budget AS roi, 
    m.id AS id, 
    original_title
FROM directors AS d 
JOIN movies AS m ON d.id = m.director_id
WHERE budget IS NOT NULL 
    AND budget > 10000000
    AND revenue IS NOT NULL
ORDER BY roi DESC
LIMIT 1;
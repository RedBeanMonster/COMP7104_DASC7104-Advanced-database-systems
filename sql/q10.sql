WITH adjusted_movies AS (
    SELECT 
        id,
        original_title,
        popularity,
        CASE WHEN vote_count > 10 THEN vote_average ELSE 0 END AS adj_vote,
        revenue,
        budget
    FROM movies
)
SELECT 
    m1.id AS id,
    m1.original_title AS original_title,
    m1.revenue AS revenue,
    m1.budget AS budget,
    m1.popularity AS popularity,
    m1.adj_vote AS vote_average
FROM adjusted_movies m1
WHERE NOT EXISTS (
    SELECT 1 
    FROM adjusted_movies m2
    WHERE 
        m2.popularity > m1.popularity AND
        m2.adj_vote > m1.adj_vote AND
        m2.revenue > m1.revenue AND
        m2.budget > m1.budget
)
ORDER BY m1.budget ASC;
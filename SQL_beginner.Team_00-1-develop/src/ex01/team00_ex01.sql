-- CREATE TABLE IF NOT EXISTS routes (
--     point1 CHAR(1),
--     point2 CHAR(1),
--     cost INT
-- );

-- INSERT INTO routes (point1, point2, cost) VALUES
-- ('A', 'B', 10),
-- ('B', 'A', 10),
-- ('A', 'C', 15),
-- ('C', 'A', 15),
-- ('A', 'D', 20),
-- ('D', 'A', 20),
-- ('B', 'C', 35),
-- ('C', 'B', 35),
-- ('B', 'D', 25),
-- ('D', 'B', 25),
-- ('C', 'D', 30),
-- ('D', 'C', 30);

WITH RECURSIVE
    a_traces AS (
        SELECT
            'A' AS all,           
            point1 AS current,    
            0 AS sum_cost,        
            1 AS iter             
        FROM routes
        WHERE point1 = 'A'
        
        UNION
        
        SELECT
            CONCAT(a_traces.all, ',', routes.point2),  
            routes.point2,                             
            a_traces.sum_cost + routes.cost,          
            iter + 1                                   
        FROM routes
        JOIN a_traces ON a_traces.current = routes.point1
        WHERE
            iter < 4                                   
            AND a_traces.all NOT LIKE CONCAT('%', routes.point2, '%')
    ),
    finale as (
    SELECT 
      sum_cost + routes.cost as total_cost,
      CONCAT('{', a_traces.all, ',', 'A}') as tour
      FROM a_traces JOIN routes ON a_traces.current = routes.point1 AND routes.point2 = 'A'
    WHERE iter = 4 
    ORDER BY
      a_traces.all,
      a_traces.current
    )

SELECT * FROM finale
WHERE total_cost = (
  SELECT MIN(total_cost)
  FROM finale)
  -- для второго
UNION
SELECT * FROM finale
WHERE total_cost = (
  SELECT MAX(total_cost)
  FROM finale)
  -- для второго

ORDER BY total_cost

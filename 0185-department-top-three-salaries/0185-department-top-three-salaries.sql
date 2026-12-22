SELECT
    Department,
    Employee,
    Salary
FROM (
    SELECT
        e.id,
        d.name AS Department,
        e.name AS Employee,
        e.salary,
        DENSE_RANK() OVER (
            PARTITION BY e.departmentId
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM Employee e
    LEFT JOIN Department d
        ON e.departmentId = d.id
) t
WHERE salary_rank <= 3;
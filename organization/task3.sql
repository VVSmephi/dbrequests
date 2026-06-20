-- Задача 3: Менеджеры с подчинёнными (рекурсивный подсчёт всей иерархии)
WITH RECURSIVE sub_tree AS (
    SELECT EmployeeID AS root_id, EmployeeID AS subordinate_id
    FROM Employees

    UNION ALL

    SELECT st.root_id, e.EmployeeID
    FROM sub_tree st
    JOIN Employees e ON e.ManagerID = st.subordinate_id
    WHERE e.EmployeeID <> st.root_id
),
sub_counts AS (
    SELECT root_id, COUNT(*) - 1 AS total_subordinates
    FROM sub_tree
    GROUP BY root_id
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    (
        SELECT STRING_AGG(p.ProjectName, ', ' ORDER BY p.ProjectName)
        FROM Projects p
        WHERE p.DepartmentID = e.DepartmentID
    ) AS ProjectNames,
    (
        SELECT STRING_AGG(t.TaskName, ', ' ORDER BY t.TaskID)
        FROM Tasks t
        WHERE t.AssignedTo = e.EmployeeID
    ) AS TaskNames,
    sc.total_subordinates AS TotalSubordinates
FROM Employees e
JOIN sub_counts sc ON e.EmployeeID = sc.root_id
JOIN Roles r ON e.RoleID = r.RoleID
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE r.RoleName = 'Менеджер'
  AND sc.total_subordinates > 0
ORDER BY e.Name;

-- MySQL: замените STRING_AGG(...) на GROUP_CONCAT(... ORDER BY ... SEPARATOR ', ')

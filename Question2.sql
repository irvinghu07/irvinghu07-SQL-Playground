-- Your SQL statement for Question 2(a)
-- Find the names of employees who have the same birthday as others
SELECT EName
FROM Employee
WHERE STRFTIME('%m-%d', DOB) IN (
        SELECT STRFTIME('%m-%d', DOB) AS Birthday
        FROM Employee
        GROUP BY Birthday
        HAVING COUNT(*) > 1
    );
-- Your SQL statement for Question 2(b)
-- Find the names of employees whose salary is higher than all his/her managers' salaries
-- Finding the Maximum Manager Salary for within departments

-- SELECT W.DNO,
--     MAX(E.Salary) AS Dept_MMS
-- FROM Employee E
--     INNER JOIN Work W ON E.ENO = W.ENO
-- WHERE W.Position = 'Manager'
-- GROUP BY W.DNO;
SELECT DISTINCT EName
FROM Employee E
    INNER JOIN Work W ON E.ENO = W.ENO
    INNER JOIN (
        SELECT W.DNO,
            MAX(E.Salary) AS Dept_MMS
        FROM Employee E
            INNER JOIN Work W ON E.ENO = W.ENO
        WHERE W.Position = 'Manager'
        GROUP BY W.DNO
    ) AS MMS ON W.DNO = MMS.DNO
WHERE W.Position = 'Employee'
    AND E.Salary > MMS.Dept_MMS;
-- Your SQL statement for Question 2(c)
-- Find the names of departments that have no female employees
SELECT D.DName
FROM Department D
    INNER JOIN (
        SELECT DNO,
            SUM(
                CASE
                    WHEN E.Gender = 'F' THEN 1
                    ELSE 0
                END
            ) AS FC,
            SUM(
                CASE
                    WHEN E.Gender = 'W' THEN 1
                    ELSE 0
                END
            ) AS WC
        FROM Employee E
            INNER JOIN Work W ON E.ENO = W.ENO
        GROUP BY DNO
    ) AS DG ON D.DNO = DG.DNO
WHERE DG.FC = 0;
-- Your SQL statement for Question 2(d)
-- Find the names of departments that have insufficient budget to pay for employees' salaries
SELECT D.DName
FROM Department D
    INNER JOIN (
        SELECT W.DNO,
            SUM(E.Salary) AS DS
        FROM Employee E
            INNER JOIN Work W ON E.ENO = W.ENO
        GROUP BY W.DNO
    ) AS DSS ON D.DNO = DSS.DNO
WHERE D.Budget < DSS.DS;
-- Your SQL statement for Question 2(e)
-- Find the names of departments that have the most remaining budget after paying for employees' salaries
SELECT D.DName
FROM Department D
    INNER JOIN (
        SELECT W.DNO,
            SUM(E.Salary) AS DS
        FROM Employee E
            INNER JOIN Work W ON E.ENO = W.ENO
        GROUP BY W.DNO
    ) AS DSS ON D.DNO = DSS.DNO
ORDER BY D.Budget - DSS.DS DESC
LIMIT 1;
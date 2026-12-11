-- Timesheet Reconciliation: SQL queries
-- Database: SQLite. Tables: employees, reported_hours, clock_hours

-- Query 1: check the employees table (expect 15 rows)
SELECT * FROM employees;

-- Query 2: every day where reported and clocked hours differ by more than 15 minutes (expect 13 rows)
SELECT e.name, e.department, r.work_date,
       r.hours_reported, c.hours_clocked,
       r.hours_reported - c.hours_clocked AS difference
FROM reported_hours r
JOIN clock_hours c
  ON r.employee_id = c.employee_id AND r.work_date = c.work_date
JOIN employees e
  ON e.employee_id = r.employee_id
WHERE ABS(r.hours_reported - c.hours_clocked) > 0.25
ORDER BY ABS(r.hours_reported - c.hours_clocked) DESC;

-- Query 3: discrepancies by department
SELECT e.department,
       COUNT(*) AS days_with_issues,
       ROUND(SUM(r.hours_reported - c.hours_clocked), 2) AS net_hours_difference
FROM reported_hours r
JOIN clock_hours c
  ON r.employee_id = c.employee_id AND r.work_date = c.work_date
JOIN employees e
  ON e.employee_id = r.employee_id
WHERE ABS(r.hours_reported - c.hours_clocked) > 0.25
GROUP BY e.department
ORDER BY days_with_issues DESC;

-- Query 4: employees flagged two or more times
SELECT e.name, e.department,
       COUNT(*) AS flagged_days,
       ROUND(SUM(r.hours_reported - c.hours_clocked), 2) AS net_difference
FROM reported_hours r
JOIN clock_hours c
  ON r.employee_id = c.employee_id AND r.work_date = c.work_date
JOIN employees e
  ON e.employee_id = r.employee_id
WHERE ABS(r.hours_reported - c.hours_clocked) > 0.25
GROUP BY e.employee_id
HAVING COUNT(*) >= 2
ORDER BY flagged_days DESC, net_difference DESC;

-- Query 5: rank each discrepancy by severity
SELECT e.name, r.work_date,
       r.hours_reported - c.hours_clocked AS difference,
       CASE
         WHEN ABS(r.hours_reported - c.hours_clocked) >= 2 THEN 'High'
         WHEN ABS(r.hours_reported - c.hours_clocked) >= 1 THEN 'Medium'
         ELSE 'Low'
       END AS severity
FROM reported_hours r
JOIN clock_hours c
  ON r.employee_id = c.employee_id AND r.work_date = c.work_date
JOIN employees e
  ON e.employee_id = r.employee_id
WHERE ABS(r.hours_reported - c.hours_clocked) > 0.25
ORDER BY ABS(r.hours_reported - c.hours_clocked) DESC;

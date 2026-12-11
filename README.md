# Timesheet Reconciliation (SQL)

Finding discrepancies between employee-reported hours and clock-in/out records.

All data is synthetic (15 employees, 10 workdays, 150 records per table). No real company data is used.

## Question
Which employees reported hours that don't match their clocked hours, and by how much?

## Tools
SQLite, DB Browser for SQLite

## Data
- employees.csv: employee_id, name, department
- reported_hours.csv: hours each employee reported per day
- clock_hours.csv: hours recorded by the time clock per day

## Approach
1. Joined reported hours to clocked hours by employee and date
2. Flagged days where the difference exceeded 15 minutes
3. Summarized discrepancies by department and by employee
4. Ranked each flagged day by severity (High / Medium / Low)

## Key findings
- 13 of 150 entries (8.7%) differed by more than 15 minutes
- 11 were over-reported and 2 under-reported, a net 11.75 extra paid hours
- Operations and Finance had the most flagged days (5 each)
- 3 employees were flagged twice: Daniel Kim, Victor Diaz, Lucas Meyer

## SQL skills shown
JOIN (3 tables), GROUP BY, HAVING, CASE, ABS, ROUND, aggregate functions

## Files
- queries.sql: all five queries
- Timesheet.db: the SQLite database
- *.csv: the source data

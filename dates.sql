SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;

SELECT CURRENT_DATE;


SELECT COUNT(*)
FROM job_postings_fact
WHERE job_posted_date = CURRENT_DATE;



SELECT COUNT(*)
FROM job_postings_fact
WHERE job_posted_date = '2023-01-01';


SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date::DATE AS date
FROM job_postings_fact;

SELECT '2023-01-01'::date - '2022-12-25'::date AS days_difference;

SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date at TIME ZONE 'UTC' at time zone 'EST' AS date_est
FROM job_postings_fact
    LIMIT 10;


SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC'
                    AT TIME ZONE 'EST' AS date_time,
    EXTRACT(MONTH FROM job_posted_date) AS date_month
FROM job_postings_fact
LIMIT 5;


SELECT
    COUNT(job_id),
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact
GROUP BY month
LIMIT 5;

SELECT
    COUNT(job_id),
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact
GROUP BY month;


SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY month
ORDER BY job_posted_count DESC;
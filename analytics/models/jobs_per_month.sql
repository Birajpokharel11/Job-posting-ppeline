SELECT 
    DATE_TRUNC('month', search_date) AS month,
    search_term AS role,
    COUNT(*) AS POSTINGS
FROM {{ref('job_postings')}}
GROUP BY MONTH, ROLE
ORDER BY MONTH, ROLE
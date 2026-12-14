/*What are the top skills based on salary?*/



SELECT
    skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL AND job_work_from_home = True
GROUP BY
    skills
ORDER BY
    avg_salary DESC
  
LIMIT 25

/*- Big Data and Data Engineering: PySpark ($208,172), Databricks and Airflow suggest that companies highly value analysts who can process large datasets and build data pipelines.

- Advanced Python and Analytics: Pandas ($151,821), NumPy, Jupyter and Scikit-learn highlight the importance of Python for data manipulation, statistical analysis and machine learning.

- Cloud and Development Technologies: Bitbucket ($189,155), GitLab, Linux and Kubernetes indicate that high-paying analyst roles increasingly involve cloud infrastructure, automation and collaboration with engineering teams.*/
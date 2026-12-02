# Data-Analyst-Job-Analysis

Analyzing job postings for data analytics and skills required.

# Data Analyst Job Market & Skills Analysis

## 📁 Dataset

The dataset used in this project was obtained through the dataset link provided by Luke Barousse in his Data Analyst Job Analysis course.

- **Dataset:** Data Analyst Job Postings
- **Source:** [View and download the dataset](https://drive.google.com/drive/folders/1egWenKd_r3LRpdCf4SsqTeFZ1ZdY3DNx?usp=drive_link)

The dataset was imported into a local MySQL 8.0 database for analysis. It was not included in this repository.

## 📊 Project Overview

This project explores the data analytics job market to answer a critical question for aspiring professionals: **What are the most optimal skills to learn—balancing high employer demand with competitive compensation?**



Using a local MySQL relational database containing millions of records, this project uses modular SQL queries (CTEs, window functions, and multi-table joins) to extract market insights, evaluate compensation trends, and establish a transparent skill-ranking heuristic.

---

## 🛠️ Tech Stack & Environment

- **Database:** MySQL 8.0
- **Platform:** MySQL Workbench
- **Techniques:** Common Table Expressions (CTEs), Window Functions (`DENSE_RANK()`, `ROW_NUMBER()`), Multi-table Relational Joins, and Aggregations.

---

## 📈 Key Findings & Insights

### Top Optimal Skills

Using a weighted ranking method that assigns 70% importance to demand rank and 30% to average-salary rank, **Snowflake ranks first**, followed by Spark and Python.

- **Snowflake (#1):** 6,194 job postings and an average yearly salary of $111,577.72.
- **Spark (#2):** 5,041 job postings and an average yearly salary of $113,001.94.
- **Python (#3):** 57,326 job postings and an average yearly salary of $101,511.85.
- **Cloud platforms remain prominent:** Azure ranks #4 and AWS #5, while Hadoop ranks #6.
- **The demand leaders are different from the optimality leaders:** SQL has 92,628 postings and Tableau has 46,554, but they rank #9 and #10 respectively under the weighted score.
- **Salary and demand involve trade-offs:** Spark has a higher average salary than Snowflake, but Snowflake ranks first because the combined ranking also considers demand.

These findings describe the supplied dataset and the ranking methodology. They should not be interpreted as universal recommendations or proof that learning a particular skill will cause a higher salary.

---

## 🧠 Methodology & Analytical Notes

- **Demand Definition:** Skill demand is measured by counting Data Analyst job postings associated with each skill.
- **Demand Percentage:** `demand_percentage` represents the percentage of all Data Analyst job postings in the dataset that mention a given skill. Because a posting can mention multiple skills, percentages across different skills can add up to more than 100%.
- **Salary Calculation:** Average yearly salary is calculated from postings with available yearly salary data. Salary observations may represent only a subset of postings mentioning a skill.
- **Demand Threshold:** Skills with fewer than 100 associated Data Analyst postings are excluded from the demand-ranking stage to reduce the influence of very low-frequency skills.
- **Weighted Ranking Heuristic:** The optimality score is calculated as `(0.7 * rnk1) + (0.3 * rnk2)`, where `rnk1` represents demand rank and `rnk2` represents average-salary rank. Lower scores are better. The 70/30 weighting is a project-specific assumption that prioritizes employer demand over compensation; it is not an industry-standard formula.
- **Correlation vs. Causation:** Higher average salaries associated with a skill do not establish that the skill itself causes higher pay. Seniority, location, industry, job responsibilities and other factors may influence compensation.
- **Data Limitations:** Results depend on the dataset's coverage, skill labels, available salary information and job-posting characteristics.

---

## 📂 Query Architecture

The analysis is broken down into structured, modular steps:

- **Market Overview:** Evaluates average yearly compensation across job titles.
- **Skill Demand Mapping:** Relates job postings down to specific required technical skills using relational schema mapping.
- **Demand Share Calculation:** Computes proportional occurrence rates across the market.
- **Optimal Skill Ranking:** Implements a multi-objective ranking model combining demand volume and salary data to identify top career investments.

## ⚠️ Limitations

- Salary information is unavailable for many job postings, so salary-based results represent only postings with reported annual salary data.
- The analysis measures associations between skills and salaries, not causal effects.
- The optimality score is a heuristic created for this project and is not an industry-standard ranking.
- The top-salary analysis uses a relatively small subset of postings and should therefore be interpreted cautiously.
- Job postings may contain overlapping skill requirements, meaning skill demand counts represent skill occurrences rather than mutually exclusive jobs.

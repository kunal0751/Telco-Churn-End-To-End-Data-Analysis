CREATE TABLE churn (
    customerID              VARCHAR(30) PRIMARY KEY,
    gender                  VARCHAR(10),
    SeniorCitizen           INT,
    Partner                 VARCHAR(5),
    Dependents              VARCHAR(5),
    tenure                  INT,
    PhoneService            VARCHAR(5),
    MultipleLines           VARCHAR(20),
    InternetService         VARCHAR(20),
    OnlineSecurity          VARCHAR(20),
    OnlineBackup            VARCHAR(20),
    DeviceProtection        VARCHAR(20),
    TechSupport             VARCHAR(20),
    StreamingTV             VARCHAR(20),
    StreamingMovies         VARCHAR(20),
    Contract                VARCHAR(20),
    PaperlessBilling        VARCHAR(5),
    PaymentMethod           VARCHAR(30),
    MonthlyCharges          NUMERIC(10,2),
    TotalCharges            NUMERIC(10,2),
    Churn                   VARCHAR(5),
    TenureGroup             VARCHAR(10),
    higher_monthly_charges  VARCHAR(10)
);
select * from churn;

-- Q1. How many customers are there in total?
select count( customerid) from churn;

-- Q2. How many customers churned and how many stayed?
select churn, count(*) as Total_customer  from churn
group by churn;

-- Q3. What is the overall churn rate?
select round(avg((churn='Yes')::int)*100,2) as churn_rate
from churn;
-- Q4. What are the average, minimum and maximum monthly charges?
select * from churn;

select
round(avg(monthlycharges)::numeric,2) as avg_charges,
round(min(monthlycharges)::numeric,2) as min_charges,
round(max(monthlycharges)::numeric,2) as max_charges
from churn;

-- Q5. How many customers are there for each contract type?

select 
Contract,
count (*) as total 
from churn
group by Contract;

-- Q6. How many senior citizens are there?

select 
SeniorCitizen,
count(*)  as citizens_count
from churn
group by SeniorCitizen;

-- Q7. Which customers have a tenure of more than 60 months?

select 
customerID,
tenure
from churn
where tenure >60
order by tenure desc ;

-- Q8. What is the churn rate by gender?

select 
gender,
churn,
count(*) as total
from churn
group by churn,gender
order  by total desc;

-- Q9. What is the churn rate by contract type?

select 
Contract,
count (*) filter (where churn ='Yes') as churned,
round(100.0 * count (*) filter (where churn ='Yes') / count(*),2) as churn_rate
from churn
group by contract
order by churn_rate desc;

-- Q10. What is the churn rate for senior and non-senior customers?

select 
seniorcitizen,
count (*) filter(where churn='Yes') as churned,
round(100.0 * count (*) filter(where churn='Yes')/count (*),2) as churn_rate
from churn 
group by seniorcitizen
order by churn_rate desc;

-- Q11. What is the churn rate by internet service?

select internetservice,
count(*) filter (where churn ='Yes')as Churned,
round(100.0 * count (*) filter (where churn='Yes')/count(*),2) as churn_rate 
from churn
group by internetservice
order by churn_rate

-- Q12. What is the churn rate by payment method?
select * from churn;

select 
paymentmethod,
count (*) filter (where churn='Yes') as churned,
round(100.0 * count(*) filter (where churn='Yes')/count (*),2)as churn_rate
from churn
group by paymentmethod
order by churn_rate desc;
-- Q13. How does churn differ for customers with and without partners or dependents?


select 
partner,
dependents,
count(*)as total,
count(*) filter (where churn ='Yes')as churned,
round(100.0 * count(*) filter (where churn='Yes')/count (*),2)as churn_rate
from churn
group by partner,dependents
order by churn_rate desc;


-- Q14. What is the average tenure of churned and retained customers?
select * from Churn;

select 
churn,
round(avg(tenure),2)as avg_tenure
from churn
group by churn;

-- Q15. What is the average monthly charge of churned and retained customers?
select 
churn,
round(avg(monthlycharges)::numeric,2)as avg_tenure
from churn
group by churn;

-- Q16. What is the churn rate by tenure group?


select
tenuregroup,
count(*) as total,
count(*) filter(where churn='Yes') as churned,
round(100.0 * count (*) filter (where churn ='Yes')/count (*),2)as churn_rate
from churn
group by tenuregroup
order by churn_rate desc;

-- Q17.  How much monthly revenue is lost because of churn?

select
sum(monthlycharges)as total_charges
from churn
where churn='Yes';

-- Q18. Which payment methods have a churn rate above 20%?

select paymentmethod,
round(100.0* count(*) filter (where churn ='Yes')/count(*),2) as churn_rate
from churn
group by paymentmethod
having 100.0* count(*) filter (where churn ='Yes')/count(*)>20
order by churn_rate desc;

-- Q19. Which combination of contract and internet service has the highest churn rate?
select * from churn;

select 
Contract,
internetservice,
count(*)as total,
count(*) filter(where churn='Yes') as churned,
round(100.0 * count (*) filter (where churn ='Yes')/count (*),2)as churn_rate
from churn
group by contract,internetservice
order by churn_rate desc;

-- Q20. How does churn differ for Fiber optic customers with and without OnlineSecurity and TechSupport?

select 
OnlineSecurity,
TechSupport,
count(*)as total,
count(*) filter (where churn ='Yes')as churnrd,
round(100.0 * count(*) filter (where churn ='Yes')/count(*),2)as chure_rate
from churn
where InternetService = 'Fiber optic'
group by OnlineSecurity,TechSupport
order by chure_rate desc;

-- Q21. Who are the top 10 churned customers by total charges?
select * from churn;

select 
customerID,
TotalCharges,
tenure,
Contract
from churn
where churn = 'Yes'
order by TotalCharges desc 
limit 10;


-- Q22. Which customers pay more than the average monthly charge of their contract type?

SELECT contract,
       ROUND(MAX(avg_charge), 2) AS avg_charge,
       COUNT(*) AS customers_above_avg
FROM (
    SELECT contract,
           monthlycharges,
           AVG(monthlycharges) OVER (PARTITION BY contract) AS avg_charge
    FROM churn
) AS t
WHERE monthlycharges > avg_charge
GROUP BY contract
ORDER BY contract;

-- Q23. Who are the top 3 customers by monthly charges within each internet service?

SELECT customerid,
       internetservice,
       monthlycharges,
       rn AS rank_no
FROM (
    SELECT customerid,
           internetservice,
           monthlycharges,
           ROW_NUMBER() OVER (
               PARTITION BY internetservice
               ORDER BY monthlycharges DESC, customerid
           ) AS rn
    FROM churn
) AS t
WHERE rn <= 3
ORDER BY internetservice, rn;
-- Q24. What percentage of total churned customers does each contract type contribute?
SELECT contract,
       COUNT(*) AS churned,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS churn_share
FROM churn
WHERE churn = 'Yes'
GROUP BY contract
ORDER BY churn_share DESC;

-- Q25. Which active customers are high-risk, based on contract, tenure, internet service and payment method?
SELECT 
customerid,
tenure,
contract,
internetservice,
paymentmethod,
monthlycharges
FROM churn
WHERE churn = 'No'
  AND contract = 'Month-to-month'
  AND tenure <= 12
  AND internetservice = 'Fiber optic'
  AND paymentmethod = 'Electronic check'
ORDER BY monthlycharges DESC;
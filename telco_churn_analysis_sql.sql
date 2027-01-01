CREATE DATABASE telco_churn;

USE telco_churn;

CREATE TABLE churn_sql_copy
LIKE churn_sql;
SELECT * FROM churn_sql_copy;
SELECT COUNT(*) FROM churn_sql_copy;
INSERT INTO churn_sql_copy
SELECT * FROM churn_sql;


SELECT COUNT(*) FROM churn_sql;

SELECT COUNT(*) AS total_customers,
SUM(tenure = 0) AS zero_tenure_customers,
SUM(TotalCharges IS NULL) AS missing_total_Charges
FROM churn_sql;

SELECT COUNT(*) AS total_customers,
SUM(Churn = "Yes") AS churned_customers,
SUM(Churn = "No") AS  retained_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100,2) AS churn_rate
FROM churn_sql;


SELECT Contract , COUNT(*) ,
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100 ,2) as churn_by_contract
FROM churn_sql
GROUP BY Contract;

SELECT PaymentMethod , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 ,2) AS churn_by_paymentmethod
FROM churn_sql
GROUP BY PaymentMethod;

SELECT InternetService , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 ,2) as churned_by_internetservice
FROM churn_sql
GROUP BY InternetService;



SELECT 
CASE
	WHEN tenure <= 12 THEN "0-12 months"
    WHEN tenure <= 24 THEN "13-24 months"
    WHEN tenure <= 36 THEN "25-36 months"
    WHEN tenure <= 48 THEN "37-48 months"
    WHEN tenure <= 60 THEN "49-60 months"
    WHEN tenure <= 72 THEN "61-72 months"
    ELSE "above 72 months"
END as tenure_group,
COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100 , 2) AS churn_by_tenure
FROM churn_sql
GROUP BY 
CASE
	WHEN tenure <= 12 THEN "0-12 months"
    WHEN tenure <= 24 THEN "13-24 months"
    WHEN tenure <= 36 THEN "25-36 months"
    WHEN tenure <= 48 THEN "37-48 months"
    WHEN tenure <= 60 THEN "49-60 months"
    WHEN tenure <= 72 THEN "61-72 months"
    ELSE "above 72 months"
END;



WITH monthly_charges as(
SELECT * , 
NTILE(3) OVER(ORDER BY MonthlyCharges) AS charge_group
FROM churn_sql
)
SELECT 
CASE
	WHEN charge_group = 1 THEN "low"
    WHEN charge_group = 2 THEN "med"
    WHEN charge_group = 3 THEN "high"
END as monthlycharge_groups,
COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100 , 2) AS churn_by_monthlycharges
FROM monthly_charges
GROUP BY 
CASE
	WHEN charge_group = 1 THEN "low"
    WHEN charge_group = 2 THEN "med"
    WHEN charge_group = 3 THEN "high"
END  ;


SELECT Contract, PaymentMethod, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_contractPayment

FROM churn_sql
GROUP BY Contract, PaymentMethod;


SELECT OnlineSecurity , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_onlinesecuritiy
FROM churn_sql
GROUP BY OnlineSecurity;


SELECT TechSupport , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_techsupport
FROM churn_sql
GROUP BY TechSupport;


SELECT DeviceProtection , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_deviceprotection
FROM churn_sql
GROUP BY DeviceProtection;



SELECT SeniorCitizen , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_seniorcitizen
FROM churn_sql
GROUP BY SeniorCitizen;


SELECT Partner , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_partner
FROM churn_sql
GROUP BY Partner;


SELECT Dependents , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_dependents
FROM churn_sql
GROUP BY Dependents;


SELECT gender , COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_gender
FROM churn_sql
GROUP BY gender;


SELECT 
CASE
	WHEN tenure <= 12 THEN "0-12 months"
    WHEN tenure <= 24 THEN "13-24 months"
    WHEN tenure <= 36 THEN "25-36 months"
    WHEN tenure <= 48 THEN "37-48 months"
    WHEN tenure <= 60 THEN "49-60 months"
    WHEN tenure <= 72 THEN "61-72 months"
    ELSE "above 72 months"
END as tenuregroups, Churn,
COUNT(*),
SUM(Churn = "Yes") as churned_customers,
SUM(Churn = "No") as retained_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_partner
FROM churn_sql
GROUP BY 
CASE
	WHEN tenure <= 12 THEN "0-12 months"
    WHEN tenure <= 24 THEN "13-24 months"
    WHEN tenure <= 36 THEN "25-36 months"
    WHEN tenure <= 48 THEN "37-48 months"
    WHEN tenure <= 60 THEN "49-60 months"
    WHEN tenure <= 72 THEN "61-72 months"
    ELSE "above 72 months"
END ,Churn;


SELECT Churn , AVG(tenure) as average_tenure, AVG(MonthlyCharges) as average_monthlycharges
FROM churn_sql
GROUP BY Churn;

-- CTE must contain the columns that the outer query needs to use.

WITH risk_segmentation as (
SELECT tenure, Churn,
CASE
	WHEN tenure <= 12 THEN "high risk"
    WHEN tenure <= 36 THEN  "medium risk"
    ELSE "low risk"
END as tenure_risk
FROM churn_sql
)
SELECT tenure_risk, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100 , 2) as churn_by_tenurerisksegment
FROM risk_segmentation
GROUP BY tenure_risk;


WITH monthlycharge_risksegmentation as
(
SELECT
MonthlyCharges,Churn,
NTILE(3) OVER( ORDER BY MonthlyCharges) as chargegroup
FROM churn_sql

)
SELECT 
CASE
WHEN chargegroup = 1 THEN "low"
WHEN chargegroup = 2 THEN "med"
WHEN chargegroup =  3 THEN "high"
END as monthlycharge_group,
COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_monthlychargesegment
FROM monthlycharge_risksegmentation
GROUP BY monthlycharge_group;

/*remember this rule:
 m.charge_group → original column from the CTE.
chargegroup → new alias created in the main SELECT.
 m.chargegroup → invalid because that alias doesnt belong to CTE m.8*/

-- combined customer risk segmentation like (low charge - med low highrisk) , (med charge- all tenure risk )and high - all tenrue risks,


WITH tenurerisk_segment as
(
SELECT tenure, Churn,customerID,
CASE 
	WHEN tenure <= 12 THEN "high risk"
    WHEN tenure <= 36 THEN	"med risk"
    ELSE "low risk"
END as tenure_risk
FROM churn_sql
),
monthlycharge_segment as
(
SELECT MonthlyCharges , Churn, customerID,
NTILE(3) OVER( ORDER BY MonthlyCharges) as charge_group
FROM churn_sql
)
SELECT 
CASE
WHEN  m.charge_group = 1 THEN "low"
WHEN  m.charge_group = 2 THEN "med"
WHEN  m.charge_group = 3  THEN "high"
END as chargegroup,
t.tenure_risk ,COUNT(*),
SUM(t.Churn = "Yes") as churned_customers,
ROUND(SUM(t.Churn = "Yes")/ COUNT(*) * 100 , 2) as churn_by_tenuremonthlycharge
FROM tenurerisk_segment as t
JOIN monthlycharge_segment as m
ON t.customerId = m.customerID
GROUP BY chargegroup, t.tenure_risk;


SELECT Contract, InternetService, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100, 2) AS churn_by_contractinternet
FROM churn_sql
GROUP BY Contract , InternetService;


SELECT PaymentMethod, InternetService, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100, 2) AS churn_by_paymentinternet
FROM churn_sql
GROUP BY PaymentMethod , InternetService;


SELECT SeniorCitizen, Contract, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100, 2) AS churn_by_contractinternet
FROM churn_sql
GROUP BY SeniorCitizen, Contract;


SELECT Partner, Dependents, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100, 2) AS churn_by_partnerdependts
FROM churn_sql
GROUP BY Partner, Dependents;


SELECT Contract, InternetService,PaymentMethod, COUNT(*),
SUM(Churn = "Yes") as churned_customers,
ROUND(SUM(Churn = "Yes")/COUNT(*) * 100, 2)AS churn_by_CIP
FROM churn_sql
GROUP BY Contract, InternetService,PaymentMethod
HAVING COUNT(*)>=100
ORDER BY churn_by_CIP DESC
LIMIT 10;















 






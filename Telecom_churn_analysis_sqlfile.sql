SELECT
	*
FROM
	TELECOM_CUSTOMERS;

--Queries--

--1. How many total customers are present in the telecommunications company's dataset?
SELECT
	COUNT(*)
FROM
	TELECOM_CUSTOMERS;

--2. How many unique contract types are available in the telecom dataset
SELECT DISTINCT
	"Contract"
FROM
	TELECOM_CUSTOMERS;

--3. Display the first 20 customer records.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
LIMIT
	20;

--4.Display customer details for customers who have churned.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"Churn" = 'Yes';

--5. Display customers who have a two-year contract.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"Contract" = 'Two year';

--6. Find customers whose tenure is less than 12 months.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	TENURE < 12;

--7. Find customers whose monthly charges are greater than $80.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"MonthlyCharges" > 80.00;

--8. Find customers who have both internet service and online security.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"InternetService" <> 'No'
	AND "OnlineSecurity" = 'Yes';

--9. Find customers who use either DSL or Fiber optic internet service.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"InternetService" IN ('DSL', 'Fiber optic');

--10. Find customers whose tenure is between 12 and 36 months.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	TENURE BETWEEN 12 AND 36;
	
--11. Calculate the total number of churned customers.
SELECT
	*
FROM
	TELECOM_CUSTOMERS
WHERE
	"Churn" = 'Yes';

--12. Calculate the average monthly charges of all customers.
SELECT
	ROUND(AVG("MonthlyCharges")::NUMERIC, 2) AS AVG_MONTHLY_CHARGES
FROM
	TELECOM_CUSTOMERS;

--13. Find the maximum and minimum monthly charges.
SELECT
	MAX("MonthlyCharges") AS MAX_MONTHLY_CHARGE,
	MIN("MonthlyCharges") AS MIN_MONTHLY_CHARGE
FROM
	TELECOM_CUSTOMERS;

--14. Calculate the total monthly charges of all customers.
SELECT
	ROUND(SUM("MonthlyCharges")::NUMERIC, 2) AS TOTAL_MONTHLY_CHARGE
FROM
	TELECOM_CUSTOMERS;
	
--15. Calculate the average tenure of customers.
SELECT
	ROUND(AVG("tenure")::NUMERIC, 2) AS AVG_TENURE
FROM
	TELECOM_CUSTOMERS;

--16. Calculate the max,min tenure of customers.
SELECT
	MAX("tenure") AS MAX_TENURE,
	MIN("tenure") AS MIN_TENURE
FROM
	TELECOM_CUSTOMERS;
	
--17. Find the total number of customers in each contract type.
SELECT
	"Contract",
	COUNT("customerID")
FROM
	TELECOM_CUSTOMERS
GROUP BY
	"Contract";
	
--18. Calculate the churned customer count for each contract type.
SELECT
	"Contract",
	COUNT("Churn") AS COUNT_CHAURNED
FROM
	TELECOM_CUSTOMERS
WHERE
	"Churn" = 'Yes'
GROUP BY
	"Contract";

--19. Find payment methods having more than 1,000 customers.
SELECT
	"PaymentMethod",
	COUNT(*) AS TOTAL_CUSTOMERS
FROM
	TELECOM_CUSTOMERS
GROUP BY
	"PaymentMethod"
HAVING
	COUNT(*) > 1000;

--20.Find the average monthly charges for churned and retained customers
SELECT
	"Churn",
	ROUND(AVG("MonthlyCharges")::NUMERIC, 2) AS AVG_MONTHLY_CHARGES
FROM
	TELECOM_CUSTOMERS
GROUP BY
	"Churn";

--21. Categorize customers based on their tenure.
SELECT
	"customerID",
	"tenure",
	CASE
		WHEN "tenure" < 12 THEN 'New Customer'
		WHEN "tenure" BETWEEN 12 AND 36  THEN 'Regular Customer'
		ELSE 'Loyal Customer'
	END AS CUSTOMER_SEGMENT
FROM
	TELECOM_CUSTOMERS;
	
--22. Calculate the number of customers in each tenure segment
SELECT
	CASE
		WHEN TENURE < 12 THEN 'New Customer'
		WHEN TENURE BETWEEN 12 AND 36  THEN 'Regular Customer'
		ELSE 'Loyal Customer'
	END AS CUSTOMER_SEGMENT,
	COUNT(*) AS TOTAL_CUSTOMERS
FROM
	TELECOM_CUSTOMERS
GROUP BY
	CUSTOMER_SEGMENT;

--23. Find customers whose monthly charges are greater than the overall average monthly charges.
SELECT
	"customerID",
	"MonthlyCharges"
FROM
	TELECOM_CUSTOMERS
WHERE
	"MonthlyCharges" > (
		SELECT
			AVG("MonthlyCharges") AS AVG_MONTHLY_CHARGE
		FROM
			TELECOM_CUSTOMERS
	);

--24. Find customers who have the highest monthly charges.
SELECT
	"customerID",
	"MonthlyCharges"
FROM
	TELECOM_CUSTOMERS
WHERE
	"MonthlyCharges" = (
		SELECT
			MAX("MonthlyCharges")
		FROM
			TELECOM_CUSTOMERS
	);

--25. Find churned customers whose tenure is below the average tenure of all customers.
SELECT
	"customerID",
	TENURE,
	"Churn"
FROM
	TELECOM_CUSTOMERS
WHERE
	"Churn" = 'Yes'
	AND TENURE < (
		SELECT
			AVG(TENURE)
		FROM
			TELECOM_CUSTOMERS
	);
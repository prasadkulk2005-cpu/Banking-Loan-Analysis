-- Q1 How many loans are approved, rejected, and pending?
/*select status, count(*) as total_loans
from loan 
group by status;*/ 

-- Q2 Which loan type has the highest loan amount?
/*select loantype, count(*) as totalloans,
sum(loanamount) as totalloanamount
from loan 
group by loantype
order by totalloanamount desc;*/

-- Q3. Find the top 10 customers by annual income.
/*select ï»¿CustomerID, CustomerName, City, AnnualIncome
from customers
order by AnnualIncome desc
limit 10;*/

-- Q4. Find the defaulted loans.
/*select l.ï»¿LoanID, l.LoanType, l.LoanAmount, ld.DefaultStatus
from loan l
join loandetails ld on l.ï»¿LoanID = ld.ï»¿LoanID
where ld.defaultstatus = 'yes';*/

-- Q5. Find customer credit risk categories.
/*select RiskCategory, 
count(*) as totalCustomers,
avg(creditscore) as AvgCreditScore
from creditscore
group by RiskCategory
order by AvgCreditScore desc;*/

--  Q6. Calculate total payments by payment status.
/*select PaymentStatus,
count(*) as totaltransaction,
sum(Amountpaid) as totalamount
from payments
group by PaymentStatus;*/

-- Q7. Find customers with their loan details.
/*select c.ï»¿CustomerID, c.CustomerName, l.ï»¿LoanID, l.loanamount, l.Status
from customers c
join loan l on c.ï»¿CustomerID = l.CustomerID;*/

-- Q8. Calculate the default rate.
/*SELECT
    COUNT(*) AS TotalDisbursedLoans,
    SUM(CASE
        WHEN DefaultStatus = 'Yes' THEN 1
        ELSE 0
    END) AS DefaultedLoans,
    ROUND(
        100.0 * SUM(CASE
            WHEN DefaultStatus = 'Yes' THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS DefaultRatePercentage
FROM LoanDetails;*/ 




















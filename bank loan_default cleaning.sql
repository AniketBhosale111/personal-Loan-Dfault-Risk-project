SELECT TOP (1000) [LoanID]
      ,[Age]
      ,[Income]
      ,[LoanAmount]
      ,[CreditScore]
      ,[MonthsEmployed]
      ,[NumCreditLines]
      ,[InterestRate]
      ,[LoanTerm]
      ,[DTIRatio]
      ,[Education]
      ,[EmploymentType]
      ,[MaritalStatus]
      ,[HasMortgage]
      ,[HasDependents]
      ,[LoanPurpose]
      ,[HasCoSigner]
      ,[Defaults]
  FROM [MyDB].[dbo].[Loan_default]
  
  use MyDB;

  select*from dbo.Loan_default;

  select age,count(*)  as duplicate from Loan_default
  group by loanid,age
  having count(*)>1;

  select count(*) from dbo.Loan_default;

-- create a new column customerID
ALTER TABLE loan_default
ADD CustomerID INT IDENTITY(1,1);


select*from dbo.Loan_default;


--clean all text column trim 

select 
trim(education)as TRim_Education,
trim(Maritalstatus) as Trim_Marital_Status,
trim(loanpurpose)as Trim_loan_purpose
from loan_default;

ALTER TABLE dbo.Loan_default
ALTER COLUMN Income FLOAT;                 -- changed the income datatype to float

ALTER TABLE dbo.Loan_default               
ALTER COLUMN LoanAmount FLOAT;            --  changed the datatype loan amount to float

-- Total customers
-- total LoanAmount 
-- Total Income 

select count(*) as Total_customers,sum(loanAmount)as total_loan_amount,sum(income)as Total_income from loan_default;



-- problem statment 

-- default rate by age_group 

EXEC sp_help 'loan_default';   -- check datatype of column  



EXEC sp_rename 'loan_default.[default]', 'defaults', 'COLUMN';

 select 
 CASE 
 when age between 18 and 30 then '18-30'
 when age between 31 and 40 then '31-40'
 when age between 41 and 50 then '41-50'
 when age between 51 and 60 then '51-60'
 when age between 61 and 70 then '61-70'
 else '70+'
 end as age_group,
 
 COUNT(*) * 100.0 / (SELECT COUNT(*) FROM loan_default) AS default_rate
 from loan_default
 group by 
  CASE 
 when age between 18 and 30 then '18-30'
 when age between 31 and 40 then '31-40'
 when age between 41 and 50 then '41-50'
 when age between 51 and 60 then '51-60'
 when age between 61 and 70 then '61-70'
 else '70+'
 end order by age_group desc;
 
 
 -- avg loan amount Defaultor vs non defaultor

 select defaults,
 case
 when defaults=0 then 'Non_defaultors'
 when defaults=1 then 'defaultors'
 else 'default'
 end as defaults_status,
 avg(loanAmount) as avg_loanAmount
 from loan_default
 group by 
 defaults,
 case
 when defaults=0 then 'Non_defaultors'
 when defaults=1 then 'defaultors'
 else 'default'
 end;


 -- top 5 loanpurpose by default count

 select  top 5 loanpurpose, count(*) as default_count from loan_default
 where defaults =1
 group by loanpurpose
 order by default_count desc; 

 -- custumer with income< 30000 and default 1

 select *from loan_default where income >30000 and defaults=1;
 


 select count(*) as defaults_count from dbo.Loan_default
 where defaults =1;
 select count(*) from dbo.Loan_default where defaults =0;

 SELECT
    defaults,
    COUNT(*) AS count
FROM dbo.Loan_default
GROUP BY defaults;
 
select *
from wa_fn_usec_telco_customer_churn;

#CHECKING FOR BLANK SPACES(NULL)
select * 
from wa_fn_usec_telco_customer_churn
where totalcharges = ' ';

select customerid,tenure,totalcharges 
from wa_fn_usec_telco_customer_churn
where totalcharges = ' ';

#cleaned totalcharges replacing ' ' to zero
update wa_fn_usec_telco_customer_churn
set totalcharges = '0 '
where trim(totalcharges) = '' 
and tenure=0;

select count(*) as blankcharges
from wa_fn_usec_telco_customer_churn
where totalcharges = ' ';

select count(*) as zerocharges
from wa_fn_usec_telco_customer_churn
where totalcharges = 0;

describe wa_fn_usec_telco_customer_churn;
alter table wa_fn_usec_telco_customer_churn
modify totalcharges decimal(10,2);

#cleaning text columns  
select distinct gender
from wa_fn_usec_telco_customer_churn;

select distinct  partner
from wa_fn_usec_telco_customer_churn;

select distinct dependents
from wa_fn_usec_telco_customer_churn;

select distinct PhoneService
from wa_fn_usec_telco_customer_churn;

select distinct TechSupport
from wa_fn_usec_telco_customer_churn;

select distinct SeniorCitizen
from wa_fn_usec_telco_customer_churn;


select distinct MultipleLines
from wa_fn_usec_telco_customer_churn;

select distinct OnlineBackup
from wa_fn_usec_telco_customer_churn;

select distinct DeviceProtection
from wa_fn_usec_telco_customer_churn;

select distinct StreamingTV
from wa_fn_usec_telco_customer_churn;

select distinct StreamingMovies
from wa_fn_usec_telco_customer_churn;

#cleaning dataset using trim

update wa_fn_usec_telco_customer_churn
set customerid= trim(customerid),
gender= trim(gender),
partner= trim(partner),
dependents= trim(dependents),
contract= trim(contract),
phoneservice= trim(PhoneService),
MultipleLines= trim(multiplelines),
TechSupportInternetService= trim(InternetService),
OnlineSecurity= trim(OnlineSecurity),
OnlineBackup= trim(OnlineBackup);

update wa_fn_usec_telco_customer_churn
set DeviceProtection= trim(DeviceProtection),
TechSupport= trim(TechSupport),
StreamingTV= trim(StreamingTV),
StreamingMovies= trim(StreamingMovies),
PaperlessBilling= trim(PaperlessBilling),
PaymentMethod= trim(PaymentMethod),
Churn= trim(Churn);

#CLEANED DATASET FOR SENIOR CITIZENS
describe wa_fn_usec_telco_customer_churn;
alter table wa_fn_usec_telco_customer_churn
modify SeniorCitizen VARCHAR(3);
 
update wa_fn_usec_telco_customer_churn
set SeniorCitizen='NO'
WHERE SeniorCitizen ='0';

update wa_fn_usec_telco_customer_churn
set SeniorCitizen='YES'
WHERE SeniorCitizen ='1';

#CREATE A CLEANED DATASET FOR TENURE GROUP 
alter table wa_fn_usec_telco_customer_churn
add column tenuregroup VARCHAR(15);

update wa_fn_usec_telco_customer_churn
set tenuregroup=
case
when tenure<=12 then 'short'
when tenure<=24 then 'intermediate'
else 'long'
end;

select distinct tenuregroup
from wa_fn_usec_telco_customer_churn;

#RENAMING CONTRACT VALUES
select distinct contract
from wa_fn_usec_telco_customer_churn;

update wa_fn_usec_telco_customer_churn
set contract=
case
when contract= 'month-to-month' then 'monthly'
when contract= 'one year' then 'annually'
when contract= 'two year' then 'biannually'
else 'contract'
end;

#CLEANED DATASET FOR MONTHLYCHARGES
describe wa_fn_usec_telco_customer_churn;
alter table wa_fn_usec_telco_customer_churn
modify monthlycharges decimal(10,2);

#CHECKING FOR DUPLICATES
select 
count(customerID) as totalIDs,
count(distinct customerID) as uniqueIDs 
from wa_fn_usec_telco_customer_churn;

#OVERALL CUSTOMER CHURN
select churn, count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by churn;

select 
count(*) as totalcustomers,
sum(case when churn = 'yes' then 1 else 0 end) as churnedcustomers,
round(sum(case when churn ="yes" then 1 else 0 end)
*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn;

#churn by gender
select gender,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by gender,churn
order by gender,churn;

#churn by seniorcitizen
select seniorcitizen,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by seniorcitizen,churn
order by seniorcitizen,churn;

select seniorcitizen,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by seniorcitizen
order by churnRate desc; 

#churn by partner status
select partner,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by partner,churn
order by partner,churn;

select Partner,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by partner
order by churnRate desc;

#churn by dependents
select dependents,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by dependents,churn
order by dependents,churn;

select dependents,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by dependents
order by churnRate desc;

#tenure group vs churn
select tenuregroup,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by tenuregroup,churn
order by tenuregroup,churn;

select tenuregroup,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by tenuregroup
order by churnRate desc; 


select tenure,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by tenure
order by tenure desc; 


#churn by contract
select contract,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by contract,churn
order by contract,churn;

select contract,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by contract
order by churnRate desc;

#churn by paperless billing
select paperlessbilling,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by paperlessbilling,churn
order by paperlessbilling,churn;

#churn by payment method
select paymentmethod,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by paymentmethod,churn
order by paymentmethod,churn;

select paymentmethod,count(*) as Totalcustomers,
sum(churn= 'yes') as churnedcustomers,
round(sum(churn= 'yes')*100.0/count(*),2)as churnrate
from wa_fn_usec_telco_customer_churn
group by paymentmethod
order by churnRate desc;

#churn by phone service
select phoneservice,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by phoneservice,churn
order by phoneservice,churn;

#churn by multiple lines
select multiplelines,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by multiplelines,churn
order by multiplelines,churn;

#churn by Internet Service
select InternetService,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by InternetService,churn
order by InternetService,churn;

#churn by online security
select onlinesecurity,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by onlinesecurity,churn
order by onlinesecurity,churn;

#churn by online backup
select onlinebackup,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by onlinebackup,churn
order by onlinebackup,churn;

#churn by deviceprotection
select deviceprotection,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by deviceprotection,churn
order by deviceprotection,churn;

#churn by tech support
select techsupport,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by techsupport,churn
order by techsupport,churn;

#churn by StreamingTV
select StreamingTV,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by StreamingTV,churn
order by StreamingTV,churn;

#churn by StreamingMovies
select StreamingMovies,churn,count(*) as customercount
from wa_fn_usec_telco_customer_churn
group by StreamingMovies,churn
order by StreamingMovies,churn;

#average mothly charges for churned vs retained customers
select churn,round(avg(monthlycharges),2) as averagemonthlycharges
from wa_fn_usec_telco_customer_churn
group by churn;
CREATE DATABASE project;
USE project;
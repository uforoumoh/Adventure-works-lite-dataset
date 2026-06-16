select * from sales_data

--determine the number of orders that were successfully shipped and others
select status, count(ordernumber) as number
from sales_data 
group by status 
--2617

--determine the most ordered product
select productline, sum(quantityordered) as quantity
from sales_data
group by productline
--classic cars

--determine total revenue
select sum(sales) as total_revenue
from sales_data
--10032628.8493042

--determine revenue by year
select year_id, sum(sales) as revenue
from sales_data
group by year_id 
/* 2004	4724162.59338379
   2005	1791486.7086792
   2003	3516979.54724121 */

--determine 2003 revenue by quater
select qtr_id, sum(sales) as revenue
from sales_data
where year_id = 2003
group by qtr_id
order by qtr_id asc
/* 1 445094.689758301
   2 562365.221801758
   3 649514.541503906
   4 1860005.09417725 */

--determine 2004 revenue by quater
select qtr_id, sum(sales) as revenue
from sales_data
where year_id = 2004
group by qtr_id
order by qtr_id asc
/* 1	833730.678649902
   2	766260.730529785
   3	1109396.26745605
   4	2014774.91674805 */

--determine 2005 revenue by quater
select qtr_id, sum(sales) as revenue
from sales_data
where year_id = 2005
group by qtr_id
order by qtr_id asc
/* 1	1071992.35809326
   2	719494.350585938 */

--determine 2003 revenue by month
select month_id, sum(sales) as revenue
from sales_data
where year_id = 2003
group by month_id
order by month_id asc
/* 1	129753.599731445
   2	140836.189941406
   3	174504.900085449
   4	201609.551086426
   5	192673.109985352
   6	168082.56072998
   7	187731.880493164
   8	197809.300048828
   9	263973.360961914
  10	568290.971557617
  11	1029837.66271973
  12	261876.459899902 */

--determine 2004 revenue by month
select month_id, sum(sales) as revenue
from sales_data
where year_id = 2004
group by month_id
order by month_id asc
/* 1	316577.418762207
   2	311419.530029297
   3	205733.729858398
   4	206148.119750977
   5	273438.389648438
   6	286674.221130371
   7	327144.090942383
   8	461501.267944336
   9	320750.908569336
  10	552924.250793457
  11	1089048.00762939
  12	372802.658325195 */

--determine 2005 revenue by month
select month_id, sum(sales) as revenue
from sales_data
where year_id = 2005
group by month_id
order by month_id asc
/* 1	339543.419616699
   2	358186.178710938
   3	374262.759765625
   4	261633.290222168
   5	457861.06036377  */

--highest revenue producing customer
select top 10 customername, sum(sales) as revenue
from sales_data
group by customername
order by revenue desc
--Euro Shopping Channel 912294.110473633

--highest revenue producing country
select top 10 country, sum(sales) as revenue
from sales_data
group by country
order by revenue desc
--USA 3627982.82574463


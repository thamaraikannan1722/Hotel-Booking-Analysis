
select * from Hotel_Bookings

Total Bookings 
----------------------
select count(*) as Total_Bookings from Hotel_Bookings

No.of Bookings based on hotel_Type
-----------------------------------
select hotel, COUNT(*) as Total_Booking from Hotel_Bookings group by hotel 

No.of.Cancallation
-------------------
select is_canceled , COUNT(*) as Total_bookings from Hotel_Bookings group by is_canceled


1.which booking channels bring the most bookings, and which cancel most ?
--------------------------------------------------------------------------

select Distribution_channel, 
count(*) as Total_booking ,
sum(case when is_canceled = 1 then 1 else 0 end) as Bookings_Cancelled,
cast(sum(case when is_canceled =1 then 1.0 else 0 end) * 100.0/count(*) as decimal(10,2))as Cancelation_Rate from Hotel_Bookings
group by Distribution_channel order by Total_booking desc

Overall cancellation rate
-------------------------------------------------------------------

select count(*) as Total_Bookings, sum (is_canceled) as Cancelled_Bookings,
count(*) - sum(is_canceled) as Not_cancelled_bookings,
cast (sum (is_canceled) * 100.0/count(*) as decimal(10,2)) as Overall_cancellation_rate
from Hotel_Bookings

2.How does lead time (Days booked in advance) affect cancellation ?
--------------------------------------------------------------------

select 
case 
when try_convert (int,lead_time) between 0 and 7 then'0-7 days'
when try_convert(int,lead_time) between 8 and 30 then '8-30 days'
when try_convert (int,lead_time) between 31 and 90 then '31-90 days'
when try_convert (int,lead_time) > 90 then 'above 90 days' else 'unknown'end as lead_time_group,

count (*) as total_bookings, 
sum(case when is_canceled=1 then 1 else 0 end ) as calculation_booking,
cast(100.0 * sum(case when is_canceled =1 then 1 else 0 end)/count(*) as decimal(10,2)) as canceled_rate from Hotel_Bookings

group by
case 
when try_convert (int,lead_time) between 0 and 7 then '0-7 days'
when try_convert(int,lead_time) between 8 and 30 then '8-30 days'
when try_convert (int,lead_time) between 31 and 90 then '31-90 days'
when try_convert (int,lead_time) > 90 then 'above 90 days' else 'unknown'end
order by canceled_rate desc

3.Which month and season have the highest bookings,and what does that mean for pricing and staffing ?
-------------------------------------------------------------------------------------------------------

select arrival_date_month, count (*) as total_bookings,
sum (case when is_canceled = 1 then 1 else 0 end ) as booking_canceled,
CAST(sum(case when is_canceled = 1 then 1.0 else 0 end)*100.0/COUNT(*) as decimal(10,2) )as canceled_rate
from Hotel_Bookings 
GROUP BY arrival_date_month 
ORDER BY case arrival_date_month
when 'January' then 1
when 'February' then 2
when 'March' then 3
when 'April' then 4
when 'May' then 5
when 'June' then 6
when 'July' then 7
when 'August' then 8
when 'September' then 9
when 'October' then 10
when 'November' then 11
when 'December' then 12 end

select case when arrival_date_month in ('december','january','february') then 'winter'
when arrival_date_month in ('march','april','may') then 'spring'
when arrival_date_month in ('june','july','august') then 'summer' else 'autumn' end as season,
COUNT(*) as total_bookings,
sum(case when is_canceled = 1 then 1 else 0 end) as booking_canceled from Hotel_Bookings
group by case when arrival_date_month in ('december','january','february') then 'winter'
when arrival_date_month in ('march','april','may') then 'spring'
when arrival_date_month in ('june','july','august') then 'summer' else 'autumn' end
order by total_bookings desc

4.Which customer types are most valuable ?
-------------------------------------------

select customer_type ,COUNT(*) as total_bookings,
sum(case when is_canceled =1 then 1 else 0 end ) as booking_canceled,
cast(sum(case when is_canceled = 0 then adr * (stays_in_week_nights + stays_in_weekend_nights) else 0 end) as decimal(10,2)) as estimate_revenue,
CAST(avg (adr) as decimal(10,2) )as average_rate from Hotel_Bookings
group by customer_type order  by estimate_revenue desc 
















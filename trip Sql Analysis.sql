SELECT * FROM sys.trip_data;
### Total number of Rows 
Select count(*) from trip_data;
### count Distinct Values

SELECT count(distinct ride_id) from trip_data;

### Maximum, Minimum, Mean
Select 
max(ride_length) as Max_value,
min(ride_length) as Min_value,
avg(ride_length) as Mean_value
from trip_data;

###Summary Statistics
select member_casual, count(*) as count_Category,
sum(week_day) as weekday_total_value,
avg(week_day) as weekday_avg_value
from trip_data
group by member_casual order by weekday_total_value desc;

### According to the each day of weekday member_casual 
select week_day,member_casual,count(*) as number_of_rides
from trip_data group by week_day,member_casual 
order by week_day;
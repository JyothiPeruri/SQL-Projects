-- 1) load the data from any database
-- I have loaded the data from the pandas

-- 2) to find the information about the table
 desc hotel_analysis;
 
 -- 3)  to display the first 10 records
 select * from hotel_analysis limit 10;
 
 -- 4)  to display the last 10 records
 select * from hotel_analysis order by hotel desc limit 10;
 
 -- 5)  to find the total number of records
 select count(*) as "total_records" from hotel_analysis;  -- 119390

-- 6)   to find the null values count from the table
select count(*) as "count_null_values" from hotel_analysis where  hotel is null or is_canceled is null or lead_time is null or arrival_date_year is null or
       arrival_date_month is null;
select count(*) as "count_null_values1" from hotel_analysis where arrival_date_week_number  is null or
       arrival_date_day_of_month is null or stays_in_weekend_nights is null or
       stays_in_week_nights is null or adults is null;
  select count(*) as "count_null_values2" from hotel_analysis where children is null or babies is null or meal is null or
       country is null or market_segment is null;  -- 492 null values
 select count(*) as "count_null_values3" from hotel_analysis where distribution_channel is null or
       is_repeated_guest is null or previous_cancellations is null or
       previous_bookings_not_canceled is null or reserved_room_type is null;
select count(*) as "count_null_values" from hotel_analysis where assigned_room_type is null or booking_changes is null or deposit_type is null or agent is null or
       company is null ; -- 119173
select count(*) as "count_null_values" from hotel_analysis where days_in_waiting_list is null or customer_type is null or adr is null or
       required_car_parking_spaces is null or total_of_special_requests is null or
       reservation_status is null or reservation_status_date is null;
       
       -- or


select count(*) as "count_null_values" from hotel_analysis where  hotel is null or is_canceled is null or lead_time is null or arrival_date_year is null or
       arrival_date_month is null or arrival_date_week_number is null or
       arrival_date_day_of_month is null or stays_in_weekend_nights is null or
       stays_in_week_nights is null or adults is null or children is null or babies is null or meal is null or
       country is null or market_segment is null or distribution_channel is null or
       is_repeated_guest is null or previous_cancellations is null or
       previous_bookings_not_canceled is null or reserved_room_type is null or
       assigned_room_type is null or booking_changes is null or  deposit_type is null or agent is null or
       company is null or days_in_waiting_list is null or customer_type is null or adr is null or
       required_car_parking_spaces is null or total_of_special_requests is null or
       reservation_status is null or reservation_status_date is null;
       
       
       -- 7) to find all the unique records from the table
       select distinct * from hotel_analysis;
        

       
       -- 8) Find the total count of the unique records from the table.
    select count(*) as count_of_unique from (select distinct * from hotel_analysis)as unique_records;
 
	   -- 9) to find the average lead_time based on the country
select country,avg(lead_time) as average_of_lead_time from hotel_analysis group by country ;
 
	  -- 10)  What is the most common market segment in the hotel bookings dataset, and how many bookings belong to this segment?
select market_segment,count(*) as booking_count from hotel_analysis group by market_segment order by booking_count desc limit 1;
  
	 -- 11) What is the total number of bookings that were canceled and that were not canceled in the hotel bookings dataset?
select is_canceled,count(*) as total_bookings from hotel_analysis group by is_canceled ;
   
     -- 12) Which hotel has the highest number of bookings in the dataset, and how many bookings were made for this hotel?
select hotel, count(*) as total from hotel_analysis group by hotel order by total desc limit 1;
     
     -- 13)  What is the distribution of hotel bookings between cancellations and non-cancellations?
SELECT 
    CASE 
        WHEN "is_cancelled" = 1 THEN 'Cancelled'
        ELSE 'Not Cancelled'
    END AS booking_status,
    COUNT(*) AS booking_count
FROM hotel_analysis
GROUP BY booking_status;
     
     -- 14)  display the records from all the hotel bookings made through the direct market segment.
select * from hotel_analysis where market_segment="Direct";
     
     -- 15)  display the records where the lead_time is above 250 and below 500
select * from hotel_analysis where lead_time> 250 AND   lead_time < 500;
     
     
     
     
     
     alter table hotel_analysis add column avg_lead_time float ;
     select avg(lead_time) `average` from hotel_analysis;
     UPDATE hotel_analysis SET avg_lead_time = ABS((SELECT AVG(lead_time) FROM hotel_analysis) - lead_time);
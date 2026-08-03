CREATE TABLE IF NOT EXISTS bookings_staging (
    booking_id          TEXT,  
    guest_name          TEXT,
    guest_phone         TEXT,  
    guest_city          TEXT,
    guest_nationality   TEXT,  
    room_no             TEXT,
    room_type           TEXT,  
    room_rate_per_night TEXT,
    check_in_date       TEXT,  
    check_out_date      TEXT,
    nights_stayed       TEXT,  
    staff_name          TEXT,
    staff_department    TEXT,  
    staff_salary        TEXT,
    payment_method      TEXT,  
    booking_status      TEXT,
    total_amount        TEXT,  
    service_used        TEXT,
    service_price       TEXT,  
    guest_rating        TEXT
);
select * from bookings_staging;

--==============CLEANING DATA====--------
SELECT DISTINCT booking_id from bookings_staging;

-- 1. booking_id
	SELECT booking_id, COUNT(*) FROM bookings_staging --checking duplicates
	GROUP BY booking_id  HAVING COUNT(*) > 1;
	--removing duplicates
	DELETE FROM bookings_staging
	WHERE ctid NOT IN (
	  SELECT MIN(ctid)
	  FROM bookings_staging
	  GROUP BY booking_id
	) returning *;

	UPDATE bookings_staging
	SET booking_id = TRIM(booking_id) returning *; --remove leading and trailing spaces
	
-- 2. guest_name
	SELECT DISTINCT guest_name 
	   FROM bookings_staging 
	      ORDER BY guest_name; -- checking guest_name status
	
	UPDATE bookings_staging --sets column to first letter capitalize
	SET guest_name = INITCAP(guest_name) returning *;

	UPDATE bookings_staging 
	  SET guest_name = TRIM(guest_name) returning *; --remove leading and trailing spaces
	
	--checking for nulls
	SELECT COUNT(*) FROM bookings_staging WHERE guest_name IS NULL OR guest_name = '';

-- 3. guest_phone
	
	SELECT guest_name,guest_phone 
	FROM bookings_staging 
	WHERE guest_phone IS NULL OR guest_phone = '';
	
	UPDATE bookings_staging 
	SET guest_phone = TRIM(guest_phone); --remove leading and trailing spaces
	
	SELECT DISTINCT guest_phone FROM bookings_staging ORDER BY guest_phone;

	--removing nulls----
	
	UPDATE bookings_staging
	SET guest_phone = 'not provided'
	WHERE is null returning*;

	UPDATE bookings_staging --getting rid of dash -
	    SET guest_phone = REPLACE(guest_phone, '-', '') returning*;

	--set the guest phone with '07' prefix
	
	UPDATE bookings_staging
	SET guest_phone = CONCAT('0', RIGHT(guest_phone ,9))
	WHERE guest_phone NOT LIKE 'not provided';
	
	select guest_phone from bookings_staging;
	select Replace(guest_phone,left(guest_phone,4),'') from bookings_staging;
	
-- 4. guest_city

	SELECT * from bookings_staging;
	SELECT DISTINCT guest_city FROM bookings_staging ORDER BY guest_city; -- checking guest_city status
	
	UPDATE bookings_staging --sets column to first letter capitalize
	SET guest_city = INITCAP(guest_city) returning *;

	UPDATE bookings_staging SET guest_city = TRIM(guest_city); --remove leading and trailing spaces

	--fill null city values
	SELECT * FROM bookings_staging WHERE guest_city IS NULL OR guest_city = '';
	UPDATE bookings_staging
		SET guest_city = 'not provided'
	WHERE guest_city IS NULL RETURNING*;
	
-- 5. guest_nationality
	SELECT DISTINCT 
	guest_nationality FROM bookings_staging
	  ORDER BY guest_nationality; -- checking guest_name status
		
	UPDATE bookings_staging --sets column to first letter capitalize
	SET guest_nationality = INITCAP(guest_nationality)returning *;

	UPDATE bookings_staging 
	  SET staff_name = TRIM(staff_name) returning *; --remove leading and trailing spaces

-- 6. room_no

		UPDATE bookings_staging 
		  SET room_no = TRIM(room_no); --remove leading and trailing spaces
		  
		
-- 7. room_type

	SELECT DISTINCT room_type 
	FROM bookings_staging 
	ORDER BY room_type;    -- checking room_type status
	
	UPDATE bookings_staging --sets column to first letter capitalize
	SET room_type = INITCAP(room_type) returning *;

	UPDATE bookings_staging 
	SET room_type = TRIM(room_type); --remove leading and trailing spaces

	-- change room type
	UPDATE bookings_staging
	SET room_type = CASE
						WHEN room_type = 'Dlx' THEN 'Deluxe'     -------standardising room type
						WHEN room_type = 'Std' THEN 'Standard'
						ELSE room_type
					end returning *;
		
-- 8. room_rate_per_night
	select * from bookings_staging;
	UPDATE bookings_staging 
	SET room_rate_per_night = TRIM(room_rate_per_night);--remove leading and trailing spaces
	
		UPDATE bookings_staging 
	SET room_rate_per_night = TRIM(room_rate_per_night);
	
-- 9. check_in_date
		select * from bookings_staging;

UPDATE bookings_staging 
  set = TRIM(check_in_date); --remove leading and trailing spaces
 
 select   
       case
       when check_in_date ~ '^[0-9]+$'then date '1899-12-30' + check_in_date::int
    when check_in_date ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'                              
        then to_date(check_in_date, 'MM-DD-YYYY')
       else NULL::date
end as check_in_date_clean
from bookings_staging;

-----------Updating the checking_in_date to right_fommat---------
update bookings_staging 
set check_in_date = case
	 when check_in_date ~ '^[0-9]+$'then date '1899-12-30' + check_in_date::int
     when check_in_date ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'  then to_date(check_in_date, 'MM-DD-YYYY')
       else NULL::date
end returning *;

select booking_id, nights_stayed,
          (check_out_date - check_in_date) as stay_period
          from bookings
        order by stay_period desc;
	
select * from bookings;

select booking_id,check_in_date, check_out_date ,nights_stayed,(check_out_date - check_in_date) as stay_period
from bookings
where booking_id in('BK0067','BK0147','BK0047', 'BK0207', 'BK0087', 'BK0107', 'BK9002','BK9003', 'BK0127','BK0027' ,'BK0007');


-- 10. check_out_date
	UPDATE bookings_staging SET check_out_date = TRIM(check_out_date); --remove leading and trailing spaces
  
	select   
       case
       when check_out_date ~ '^7[0-9]+$' then date '1899-12-30' + check_out_date::int   76778878 
    when check_out_date ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'  
        then to_date(check_out_date, 'MM-DD-YYYY')
       else NULL::date
end as check_out_date_clean
from bookings_staging;

  update bookings_staging 
set check_out_date = case
	 when check_out_date ~ '^[0-9]+$'then date '1899-12-30' + check_out_date::int
     when check_out_date ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'  then to_date(check_out_date, 'MM-DD-YYYY')
       else NULL::date
end returning *;
select check_out_date,check_in_date from bookings_staging;

select date'1899-12-30' + 45633;

-- 11. nights_stayed

	UPDATE bookings_staging SET nights_stayed = TRIM(nights_stayed); --remove leading and trailing spaces
	
	UPDATE bookings_staging 
	SET nights_stayed = REPLACE(nights_stayed, '-', '') 
	returning *;
	select distinct nights_stayed from bookings_staging;
	
         ----------or-----------
		 
	UPDATE bookings_staging
	SET nights_stayed = ABS(nights_stayed::int) returning *;
	         
	      update bookings_staging 
	      set nights_stayed = '-2'-------------confirming whether method two works
	      where booking_id ='BK0154';
	      select * from bookings_staging 
	      where booking_id = 'BK0154';

-------- 12. staff_name

	SELECT DISTINCT staff_name FROM bookings_staging ORDER BY staff_name; -- checking guest_name status

	UPDATE bookings_staging --sets column to first letter capitalize
	SET staff_name = INITCAP(staff_name) returning*;

	UPDATE bookings_staging 
	SET staff_name = TRIM(staff_name); --remove leading and trailing spaces

-- 13. staff_department

	UPDATE bookings_staging SET staff_department = 
	TRIM(staff_department);

update bookings_staging
 SET staff_department= INITCAP(staff_department) returning*;--remove leading and trailing spaces

 select distinct staff_department from bookings_staging;
-- 14. staff_salary

 select distinct staff_salary from bookings_staging;
 
  select * from bookings_staging 
  where staff_salary like'%KES%'; -------checking for staff with salary ='KES' ONLY
   
  update bookings_staging 
    set staff_salary = null
    where staff_salary like '%KES%' returning *;
    
    
	UPDATE bookings_staging 
       SET staff_salary = TRIM(staff_salary);
	                                                               --remove leading and trailing spaces

-- 15. payment_method
	SELECT DISTINCT payment_method 
	FROM bookings_staging ORDER BY payment_method; -- checking payment_method status
	
	UPDATE bookings_staging              --sets column to first letter capitalize
	SET payment_method = INITCAP(payment_method);

	UPDATE bookings_staging 
	SET payment_method = TRIM(payment_method); --remove leading and trailing spaces
	
	-- standardize payment method column
	UPDATE bookings_staging
	SET payment_method = 'M-Pesa'
		WHERE payment_method = 'Mpesa' returning *;

-- 16. booking_status

	UPDATE bookings_staging 
	SET booking_status = TRIM(booking_status); --remove leading and trailing spaces
 
	update bookings_staging 
	set booking_status =INITCAP(booking_status) returning*;
	
	SELECT DISTINCT booking_status 
	FROM bookings_staging 
	ORDER BY booking_status; -- checking booking_status status
	

-- 17. total_amount
	select *from bookings_staging;
  select distinct total_amount from bookings_staging;
	UPDATE bookings_staging 
	SET total_amount = TRIM(total_amount) returning*; --remove leading and trailing spaces
					
	--set null values
	UPDATE bookings_staging
	   SET total_amount = NULL 
	       WHERE total_amount LIKE ',' returning *;
	
	--remove 'KES ' from total amount
	   UPDATE bookings_staging 
	SET total_amount = REPLACE(total_amount, 'KES ', '')
	WHERE total_amount LIKE 'K%'  returning *;
	
		UPDATE bookings_staging 
	SET total_amount = NULL
	WHERE total_amount = ',' returning *;
		select * from bookings_staging 
		where staff_name = 'Tony Karanja';
		
		-- 18. service_used
	UPDATE bookings_staging 
	SET service_used = TRIM(service_used);--remove leading and trailing spaces
	
	SELECT service_used FROM bookings_staging 
	WHERE service_used IS NULL OR service_used = ''; --checking null values

-- 19. service_price
	UPDATE bookings_staging 
	SET service_price = TRIM(service_price); --remove leading and trailing spaces
		 
-- 20. guest_rating
	UPDATE bookings_staging 
	SET guest_rating = TRIM(guest_rating);--remove leading and trailing spaces
	
	SELECT * FROM bookings_staging 
	WHERE guest_rating IS NULL OR guest_rating = ''; --checking null values
	
	select distinct guest_rating from bookings_staging;
	
	UPDATE bookings_staging
	SET guest_rating = CASE
				WHEN guest_rating = '6' THEN '5'
				WHEN guest_rating = '0' THEN '1'
				ELSE guest_rating
						end returning *;
	
	select * from  bookings_staging;



	--=============Deliverable 2 - Analysis Queries===========----------
---1.	Revenue analysis: Total revenue by month, by room type, by payment method

		select to_char(check_in_date,'Month') as bookings_month,
		    sum(total_amount) as total_revenue
			from bookings
		   group by to_char(check_in_date,'Month')
	       order by total_revenue desc;
		   
		   select room_type as bookings_month,
		    sum(total_amount) as total_revenue
			from bookings
		   group by room_type
	       order by total_revenue desc;
		   
		   select payment_method as bookings_month,
		    sum(total_amount) as total_revenue
			from bookings
		   group by payment_method
	       order by total_revenue desc;
		   
----2.	Occupancy: Which room types are booked most? Average nights stayed per room type
    select room_type ,count(room_type) as bookings_of_rooms,
	        round(avg(nights_stayed),1)as avg_nights_stayed
			from bookings 
			group by room_type
			order by bookings_of_rooms desc;
			
---3.	Guest insights: Top 10 cities guests come from. Average rating per room type
           select guest_city,
	          count(guest_city) as guest_city_count
	            from bookings                            ----most of the guests were from nairobi the kisumu followed by eldoret
				group by guest_city
				order by guest_city_count desc;


select room_type,
     Round(avg(guest_rating),2) avg_rating
	 from bookings                                    ------standard room had the avg guests rating 
	 group by room_type
	 order by avg_rating desc;
	
      ---4.	Staff performance: Which staff handled the most bookings? Which department generates most revenue?
        select * from bookings;

	select staff_name,
	       count(booking_id) count_bookings       ------Kelvin omondi had the highest nnumber of bookings
		   from bookings 
		   group by staff_name
		   order by count_bookings desc;
		   

	select staff_department,
	      sum(total_amount)as total_revenue              ------front desk had the highsest total_revenue
		  from bookings                            
		  group by staff_department
		  order by total_revenue desc;
		  
	select staff_name,staff_salary,staff_department
	   from bookings
	    order by staff_salary desc;  
	
	
		   
---5.	Trends: Revenue growth month over month (window function). Busiest vs quietest months
   select check_in_date,to_char(check_in_date,'Month') months,total_amount as revenue,
           lag(total_amount) over(order by check_in_date) as growth_month_over_month
		   from bookings
		   order by check_in_date;
		   
       select to_char(check_in_date,'Month') months,
	         sum(total_amount) as total_revenue               --------december,novenber,september,june were the buisiest
			 from bookings                                            ---based on total_revenue
			 group by to_char(check_in_date,'Month')
			 order by total_revenue desc
			 limit 4;
			 
	   select to_char(check_in_date,'Month') months,
	         sum(total_amount) as total_revenue               --------may,august jabuary and February were the slowest
			 from bookings                                           --- based on total_revenue
			 group by to_char(check_in_date,'Month')
			 order by total_revenue
			 limit 4;

	select to_char(check_in_date,'Month') months,
	       count (booking_id) as bookings_count              --------december,october,november,june were the buisiest
			 from bookings                                            ---based on total_revenue
		   group by to_char(check_in_date,'Month') 
		   order by bookings_count desc 
		   limit 5;
           
  select to_char(check_in_date,'Month') months,
	       count (booking_id) as bookings_count              --------may,april ,jabuary and February march were the buisiest
			 from bookings                                            ---based on total_revenue
		   group by to_char(check_in_date,'Month')
		   order by bookings_count 
		   limit 5;
		   

---6.	Cancellations: Cancellation rate per room type. Revenue lost from cancellations and no-shows--
select room_type,booking_status,count(booking_status) as num_of_cancellation
      from bookings
	  group by room_type,booking_status ---------------------standard room_type had the most number of cancellation and no shows
	  having booking_status IN('Cancelled','No Show' )                   --suite had the least number of cancellation 
	  order by num_of_cancellation desc;

	  select room_type,booking_status,count(booking_status) as num_of_cancellation,
	  sum(room_rate_per_night)as total_loss
      from bookings
	  group by room_type,booking_status                 -------------penthouse had cancellations and no show gave the highest number
	  having booking_status IN ('Cancelled','No Show')                ---of losses despite standard giving the highest number of cancellation
	  order by total_loss desc;



/*----Deliverable 3 - Views, Indexes & Power BI --------*/
---At least 4 views created - one per major business area (revenue, occupancy, guests, staff
      
	   ---====⁠Revenue View (hotel_revenue_view)----====
CREATE VIEW hotel_revenue_view AS
       SELECT 
           DATE(check_in_date) AS booking_month,
           COUNT(*) AS total_bookings,
           SUM(total_amount) AS total_room_revenue,
           SUM(COALESCE(service_price, 0)) AS total_service_revenue,
            SUM(total_amount) + SUM(COALESCE(service_price, 0)) AS grand_total_revenue,
            AVG(total_amount) AS avg_room_revenue_per_booking,
        COUNT(CASE WHEN booking_status = 'Checked Out' THEN 1 END) AS successful_checkouts,
    ROUND(100.0 * COUNT(CASE WHEN booking_status = 'Checked Out' THEN 1 END) / COUNT(*), 2) AS checkout_success_rate
FROM bookings
WHERE booking_status IN ('Checked Out', 'Cancelled', 'No Show')
GROUP BY DATE(check_in_date)
ORDER BY booking_month ;
select * from hotel_revenue_view;

--------======Occupancy View (hotel_occupancy_view)=======----------
CREATE VIEW hotel_occupancy_view AS
       SELECT 
    TO_CHAR(check_in_date, 'YYYY-MM') AS booking_month,
    COUNT(DISTINCT room_no) AS unique_rooms_used,
    COUNT(*) AS total_bookings,
    SUM(nights_stayed) AS total_room_nights_sold,
    ROUND(AVG(nights_stayed), 2) AS avg_length_of_stay,
    ROUND(100.0 * COUNT(CASE WHEN booking_status = 'Checked Out' THEN 1 END) 
          / COUNT(*), 2) AS occupancy_success_rate,
    COUNT(CASE WHEN room_type = 'Suite' THEN 1 END) AS suite_bookings,
    COUNT(CASE WHEN room_type = 'Penthouse' THEN 1 END) AS penthouse_bookings,
    COUNT(CASE WHEN room_type = 'Deluxe' THEN 1 END) AS deluxe_bookings,
    COUNT(CASE WHEN room_type = 'Standard' THEN 1 END) AS standard_bookings
FROM bookings 
WHERE booking_status != 'No Show'
GROUP BY TO_CHAR(check_in_date, 'YYYY-MM')
ORDER BY booking_month;
 SELECT * FROM hotel_occupancy_view ;

 -----=====STAFF VIEW (Hotel_staff_view)======---
CREATE VIEW hotel_staff_view AS 
SELECT 
    staff_name,
    staff_department,
    COUNT(*) AS total_bookings_handled,
    SUM(total_amount) AS revenue_handled,
    Round(AVG(guest_rating),2) AS avg_customer_rating
FROM bookings
GROUP BY staff_name, staff_department;

 -----===== GUESTS VIEW  (hotel_guest_view) -----=====
CREATE OR REPLACE VIEW hotel_guest_view AS
SELECT 
    guest_nationality,
    guest_city,
    COUNT(*) AS total_bookings,
    Round(AVG(guest_rating),2) AS avg_rating,
    SUM(total_amount) AS total_spent
FROM bookings
GROUP BY guest_nationality, guest_city;

-- Show Hotel_staff_view
SELECT * FROM Hotel_staff_view;
-- Show Guest View
select * from hotel_guest_view;

---Indexes on all foreign key-equivalent columns (room_no, staff_name, guest_city, check_in_date)
select * from bookings;

-- Index on room_no 
CREATE INDEX IF NOT EXISTS idx_bookings_room_no 
ON bookings (room_no);
select idx_bookings_room_no from bookings;

-- Index on staff_name 
CREATE INDEX IF NOT EXISTS idx_bookings_staff_name 
ON bookings (staff_name);

-- Index on check_in_date 
CREATE INDEX IF NOT EXISTS idx_bookings_check_in_date 
ON bookings (check_in_date);

-- Index on guest_city 
CREATE INDEX IF NOT EXISTS idx_bookings_guest_city 
ON bookings (guest_city);

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'bookings';
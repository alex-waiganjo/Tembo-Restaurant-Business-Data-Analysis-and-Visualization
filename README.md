# Tembo Restaurant Business Analysis

 Data analysis and visualization for random Restaurant, focusing on booking operations, guest management, staff performance and hotel services improvement.

# Project Overview
1. **Raw CSV Restaurant Data containing the following details:**
    - Booking information (booking ID, dates, nights stayed)
    - Guest details (name, phone, city, nationality)
    - Room information (room number, type, rate)
    - Staff assignments (name, department, salary)
    - Payment details (method, total amount)
    - Service usage and ratings

2. **Data cleaning/transformations done in SQL**.  
    - In depth data cleaning and transformation done include:
      - Staging Table schema creation( Defining all columns and attributes)
      - Null values evaluation and filing
      - Duplicates checks and removal
      - Data standardization (formatting dates, trimming leading and trailing spaces, capitalization to title case, correcting typos)
      - Staff and payment method validation
        
3. **Business Analysis Questions:**
      - Revenue analysis: Total revenue by month, by room type, by payment method
      - Occupancy: Which room types are booked most? Average nights stayed per room type
      - Guest insights: Top 10 cities guests come from. Average rating per room type
      - Staff performance: Which staff handled the most bookings? Which department generates most revenue?
      - Trends: Revenue growth month over month (window function). Busiest vs quietest months
      - Cancellations: Cancellation rate per room type. Revenue lost from cancellations and no-shows
        
4. **Reporting Queries Involved:**
     - SQL Views:
       - guest_view
       - staff_view
       - occupancy_view
       - revenue_view

     - Indexing(Perfomance tuning)
       - idx_bookings_room_no
       - idx_bookings_staff_name
       - idx_bookings_guest_city
       - idx_bookings_check_in_date
         
5. **Data Visualisation in Power BI:**
     - Modifying the SQL views to Power BI measures
     - Creating charts, tables, slicers and text boxes to create a final dashboard and reports.
     - Creating a workspace in Power BI Service and importing all Power BI Work done for Stakeholders Business Value Analysis presentation.

6. **Final Output** 
   - Dashboard
      ![image.png](<Images/Tembo Restaurant Dashboard.png>)

   - Reports
      ![alt text](<Images/Staff Report.png>)
      ![alt text](<Images/Revenue Report.png>)
      ![alt text](<Images/Occupancy Report.png>)

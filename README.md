# Tembo Restaurant Business Analysis

Tembo Restaurant & Hotel Analytics is an end-to-end business intelligence project designed to optimize hospitality operations, guest experience, staff productivity, and revenue performance.

By leveraging a relational database workflow in PostgreSQL and interactive reporting in Power BI, raw operational records were transformed into clean analytical schemas, materialized views, optimized indexes, and stakeholder-ready executive dashboards.

# Business Intelligence Overview
1. **Raw CSV Restaurant Data containing the following details:**
    - Booking information (booking ID, dates, nights stayed)
    - Guest details (name, phone, city, nationality)
    - Room information (room number, type, rate)
    - Staff assignments (name, department, salary)
    - Payment details (method, total amount)
    - Service usage and ratings

2. **Data Processing and Engineering (SQL)**.  
    - Built staging tables and enforced schema integrity to safely process multi-source raw CSV datasets.
    - Handled data cleansing end-to-end: deduplication, null-value imputation, string standardization (trimming, title-casing, typo correction), and date formatting.
    - Validated foreign key associations for staff performance tracking and payment method classifications.
        
3. **Database Optimization and Analytics**
   - Wrote modular analytical SQL views (guest_view, staff_view, occupancy_view, revenue_view) to decouple raw storage from downstream analytical queries.
   - Implemented target B-Tree indexes on high-cardinality join and filter columns (check_in_date, staff_name, guest_city, room_no) to accelerate query execution times.
   - Used SQL window functions and CTEs to calculate Month-over-Month (MoM) revenue growth rates, churn analysis, and financial loss metrics from cancellations.
         
5. **Data Visualization(Power BI and PowerPoint)**
     - Modeled relational data in Power BI, writing custom DAX measures for operational KPIs.
     - Designed an interactive executive dashboard with dynamic slicers for deep dives into room occupancy trends, staff yield, and regional guest distribution.
     - Published reports to Power BI Service workspaces for stakeholder access and executive deck integration.
       
6. **Final Output** 
   - Dashboard
      ![image.png](<Images/Tembo Restaurant Dashboard.png>)

   - Reports
      ![alt text](<Images/Staff Report.png>)
      ![alt text](<Images/Revenue Report.png>)
      ![alt text](<Images/Occupancy Report.png>)

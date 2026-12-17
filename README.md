# ✈️ SkyRoutes Airlines \| Route Profitability & Operational Analytics

> **Business Case Study • SQL Analysis • Power BI Dashboard**\
> An end-to-end airline analytics project focused on route
> profitability, passenger occupancy, operational cost, and business
> performance.

![Project](https://img.shields.io/badge/Project-Business%20Case%20Study-142B45)
![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?logo=mysql&logoColor=white)
![Power%20BI](https://img.shields.io/badge/Visualization-Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Dataset](https://img.shields.io/badge/Dataset-12%2C000%20Flights-0F766E)

------------------------------------------------------------------------

## 📌 Project Overview

SkyRoutes Airlines operates a mix of domestic and international flight
routes. The business needs to understand which routes generate profit,
which routes are underperforming, how efficiently available seats are
being used, and how revenue compares with operating costs.

This project analyzes the supplied flight-level dataset using **MySQL**
and presents the results through an interactive **three-page Power BI
report**. The analysis is designed to support decisions around route
performance, aircraft deployment, passenger capacity, and cost control.


## 📸 Dashboard Screenshots

Explore the interactive Power BI dashboard developed for the SkyRoutes Airlines Business Case Study.

### 1. Executive Overview
![Executive Overview](screenshots/Executive Overview.png)

### 2. Route Profitability Analysis
![Route Profitability](screenshots/Route Profitability.png)

### 3. Operational & Demand Analysis
![Operational Analysis](screenshots/Operational & Demand Analysis.png)

### Business questions

-   Which routes operate most frequently?
-   Which routes generate the highest total and average profit?
-   Which routes have negative average profit?
-   What is the seat occupancy percentage by route?
-   How does profit change month by month?
-   How do domestic and international routes compare?
-   Which routes generate the most revenue per minute of flight
    duration?
-   How do aircraft type and route type relate to operating performance?

> **Data note:** This is an educational business-case dataset supplied
> for the practical exam. It should not be interpreted as audited or
> live financial information from a real airline.

------------------------------------------------------------------------

## 🎯 Project Objectives

1.  Import and inspect the airline flight dataset.
2.  Validate the dataset and understand its fields.
3.  Use SQL aggregation, filtering, grouping, and ranking to answer the
    seven analysis tasks.
4.  Build an interactive Power BI dashboard with route, financial, and
    operational views.
5.  Translate the analytical results into practical business
    recommendations.

------------------------------------------------------------------------

## 🧰 Tools & Technologies

  -----------------------------------------------------------------------
  Tool                                Purpose
  ----------------------------------- -----------------------------------
  MySQL                               Data inspection, transformation,
                                      aggregation, and analytical queries

  MySQL Workbench                     SQL development and query execution

  Microsoft Power BI Desktop          Interactive dashboard and data
                                      visualization

  DAX                                 Measures and KPI calculations in
                                      Power BI

  CSV                                 Source dataset and data exchange

  Git & GitHub                        Version control and project
                                      documentation
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 📂 Repository Structure

A clean repository structure for this project:

``` text
SkyRoutes-Airline-Analytics/
│
├── data/
│   └── AirlineRoutesData.csv
│
├── sql/
│   └── SkyRoutesAnalysis.sql
│
├── powerbi/
│   └── SkyRoutesAnalysis.pbix
│
├── report/
│   └── SkyRoutes_Business_Case_Study_Report.docx
│
├── insights/
│   └── RouteInsights.txt
│
├── screenshots/
│   ├── Executive Overview.png
│   ├── Route Profitability.png
│   └── Operational & Demand Analysis.png
│
└── README.md
```

*The folder names above are a recommended GitHub organization. Keep the
actual file names consistent with the files you upload.*

------------------------------------------------------------------------

## 📊 Dataset Description

**Source file:** `AirlineRoutesData.csv`\
**Dataset size:** 12,000 flight records and 19 columns\
**Date coverage:** 1 January 2024 -- 31 December 2025\
**Routes:** 36\
**Aircraft types:** 5\
**Route categories:** Domestic and International

### Dataset columns

  Column                 Description
  ---------------------- ----------------------------------------------
  `FlightID`             Unique identifier for each flight
  `RouteCode`            Route identifier, for example BOM-DEL
  `Origin`               Departure airport
  `Destination`          Arrival airport
  `FlightDate`           Date of the flight
  `FlightDurationMins`   Flight duration in minutes
  `AircraftType`         Aircraft type used for the flight
  `SeatsAvailable`       Total seats available on the flight
  `SeatsSold`            Number of seats sold
  `Revenue`              Revenue generated from ticket sales
  `OperationalCost`      Cost of operating the flight
  `RouteType`            Domestic or International
  `OriginLat`            Latitude of the departure airport
  `OriginLon`            Longitude of the departure airport
  `DestinationLat`       Latitude of the arrival airport
  `DestinationLon`       Longitude of the arrival airport
  `Profit`               Profit recorded for the flight
  `OccupancyPct`         Occupancy percentage recorded for the flight
  `FlightMonth`          Month grouping used for trend analysis

### Data quality checks

The supplied CSV was checked before analysis:

-   12,000 rows and 19 columns.
-   No missing cells were detected in the supplied dataset.
-   `FlightID` contains 12,000 unique values.
-   The supplied `Profit` field agrees with `Revenue - OperationalCost`
    within floating-point precision.
-   Weighted occupancy is calculated from total seats sold divided by
    total seats available.

**Financial unit limitation:** The dataset does not specify a currency
code. Therefore, financial values in this project are presented as
dataset units; no currency symbol such as ₹ or \$ is assumed.

------------------------------------------------------------------------

## 🗄️ SQL Analysis

The SQL script creates and selects the `SkyRoutesDB` database, inspects
the `AirlineRoutes` table, checks key fields, and performs the seven
analytical tasks from the practical exam.

### SQL tasks completed

  --------------------------------------------------------------------------------------
                            \# Analysis              SQL techniques
  ---------------------------- --------------------- -----------------------------------
                             1 Top 10 most frequent  `GROUP BY`, `COUNT()`, `ORDER BY`,
                               routes                `LIMIT`

                             2 Average revenue,      `AVG()`, calculated profit,
                               cost, and profit per  `GROUP BY`
                               route                 

                             3 Underperforming       `HAVING`, `AVG()`
                               routes with negative  
                               average profit        

                             4 Seat occupancy        `SUM()`, `NULLIF()`, percentage
                               percentage by route   calculation

                             5 Monthly profit trend  `GROUP BY FlightMonth, RouteCode`
                               for each route        

                             6 Domestic vs           `GROUP BY RouteType`, `SUM()`,
                               International         `AVG()`
                               profitability         

                             7 Route ranking by      `RANK() OVER()`, aggregation
                               revenue per flight    
                               minute                
  --------------------------------------------------------------------------------------

### Core business formulas

**Profit**

``` sql
Revenue - OperationalCost
```

**Seat occupancy percentage (weighted)**

``` sql
SUM(SeatsSold) * 100.0
/
NULLIF(SUM(SeatsAvailable), 0)
```

**Revenue per minute**

``` sql
SUM(Revenue)
/
NULLIF(SUM(FlightDurationMins), 0)
```

The complete SQL implementation is available in the `sql/` folder.

------------------------------------------------------------------------

## 📈 Power BI Dashboard

The Power BI report is organized into three pages so that business users
can move from an overall performance view to detailed route and
operational analysis.

### Page 1 --- Executive Overview

**Purpose:** Provide a high-level view of airline performance.

Report elements include:

-   KPI cards: Total Flights, Total Revenue, Total Cost, Total Profit,
    and Average Occupancy.
-   Monthly profit trend line chart.
-   Profit comparison by route type.
-   Revenue contribution by route type.
-   Slicers for Aircraft Type, Flight Month, and Route Code.

### Page 2 --- Route Profitability

**Purpose:** Identify profitable and loss-making routes.

Report elements include:

-   Route-level profit bar chart.
-   Origin and destination map visual using geographic fields.
-   Revenue and operating-cost comparison by route.
-   Route performance table.
-   Page navigation controls.

### Page 3 --- Operational & Demand Analysis

**Purpose:** Compare aircraft performance and passenger/flight activity.

Report elements include:

-   Profit by aircraft type.
-   Average occupancy by aircraft type.
-   Seats sold by route type.
-   Flight activity trend visual.
-   Page navigation controls.

### Recommended dashboard interactions

-   Use the Aircraft Type, Flight Month, and Route Code slicers to
    filter report visuals.
-   Sync slicers across pages where consistent filtering is required.
-   Use tooltips to show route, origin, destination, revenue, cost,
    profit, and occupancy.
-   Sort profit charts in descending order and apply a Top 10 visual
    filter where required.
-   Confirm the route cost/revenue visual is a **Stacked Column Chart**
    and the occupancy visual is a **Gauge or Donut** if matching the
    practical-exam specification exactly.

------------------------------------------------------------------------

## 🔍 Key Findings

The following figures were recalculated from the supplied CSV using
`Revenue - OperationalCost` for profit.

  KPI                                     Result
  ------------------------- --------------------
  Total flights                           12,000
  Unique routes                               36
  Aircraft types                               5
  Total revenue                 1,776,461,095.29
  Total operating cost          1,847,254,356.66
  Overall profit / (loss)     **-70,793,261.37**
  Weighted seat occupancy             **80.46%**

### Domestic vs International

  Route type        Flights   Total profit / (loss)
  --------------- --------- -----------------------
  Domestic            7,286           13,420,412.86
  International       4,714          -84,213,674.23

### Highest total-profit routes

  Route       Total profit
  --------- --------------
  CCU-DEL     2,287,177.28
  DEL-CCU     2,022,340.11
  HYD-BOM     1,730,884.91
  GOI-BOM     1,631,982.21
  BOM-COK     1,359,829.85

### Routes requiring attention

The lowest average flight-level profit in the supplied data is observed
on:

-   BOM-JFK
-   JFK-BOM
-   LHR-DEL
-   DEL-LHR
-   SIN-BOM

These routes are candidates for deeper investigation into fares, demand,
aircraft assignment, and operating costs. A negative route result should
trigger analysis rather than an automatic decision to discontinue the
route.

### Business interpretation

-   Domestic operations are profitable in aggregate, while international
    operations show a substantial aggregate loss.
-   Overall losses remain despite weighted seat occupancy of
    approximately 80.46%; occupancy alone does not explain route
    profitability.
-   High flight frequency does not necessarily mean high profitability.
-   Route and aircraft comparisons should be interpreted together
    because aircraft types may operate on different route mixes.

------------------------------------------------------------------------

## 💡 Business Recommendations

1.  **Review international route economics:** Examine fare levels,
    passenger mix, operating cost, aircraft utilization, and route
    schedules.
2.  **Investigate loss-making routes:** Prioritize routes with
    persistently negative average profit and assess whether pricing,
    frequency, or aircraft assignment can be improved.
3.  **Protect profitable routes:** Monitor the leading routes and
    identify the operational practices contributing to positive
    performance.
4.  **Optimize aircraft deployment:** Compare aircraft profitability
    within similar route and duration groups before making fleet
    decisions.
5.  **Monitor monthly performance:** Track revenue, cost, profit, and
    occupancy to identify cost spikes and weaker periods.
6.  **Expand the analytical model:** Add fuel cost, airport charges,
    route distance, passenger fare class, delays, and cancellation data
    if available.

------------------------------------------------------------------------

## 🚀 How to Run This Project

### 1. Download or clone the repository

``` bash
git clone https://github.com/Yaksh-Codes/SkyRoutes-Airline-Analytics.git
cd SkyRoutes-Airline-Analytics
```


### 2. Import the dataset into MySQL

1.  Open MySQL Workbench.
2.  Connect to your local MySQL server.
3.  Create the database:

``` sql
CREATE DATABASE SkyRoutesDB;
USE SkyRoutesDB;
```

4.  Import `data/AirlineRoutesData.csv` into a table named
    `AirlineRoutes`.
5.  Confirm the column names and data types match the CSV.

### 3. Run the SQL analysis

1.  Open `sql/SkyRoutesAnalysis.sql` in MySQL Workbench.
2.  Confirm the database and table names.
3.  Execute the script.
4.  Review the result sets for all seven tasks.

### 4. Open the Power BI dashboard

1.  Open Power BI Desktop.
2.  Open `powerbi/Route Profit Dashboard.pbix`.
3.  If prompted, update the dataset source path to the CSV in the
    repository.
4.  Refresh the data.
5.  Check the three report pages and slicer interactions.

------------------------------------------------------------------------

## 📦 Deliverables

  -----------------------------------------------------------------------
  Deliverable                         Description
  ----------------------------------- -----------------------------------
  Dataset CSV                         Flight-level airline operational
                                      and financial data

  SQL script                          Data inspection and seven business
                                      analysis queries

  Power BI PBIX                       Three-page interactive dashboard

  Business Case Study Report          Detailed methodology, findings,
                                      visual analysis, and
                                      recommendations

  Route Insights                      Short summary of the main findings
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## ⚠️ Limitations

-   The data is an educational case-study dataset, not verified live
    airline data.
-   The currency is not specified in the source file.
-   The dataset covers January 2024 to December 2025 only.
-   Fuel prices, airport charges, crew costs, route distance, fare
    classes, delays, and cancellations are not included.
-   Revenue per minute is a revenue-efficiency measure, not a
    profit-per-minute measure.
-   Observed relationships do not prove that aircraft type or route
    category alone causes a profit or loss.

------------------------------------------------------------------------

## 👨‍💻 Author

**Yaksh Patel**\
Data Analytics \| SQL \| Power BI \| Business Intelligence

-   GitHub: `https://github.com/Yaksh-Codes`
-   LinkedIn: `https://www.linkedin.com/in/Yaksh19`

------------------------------------------------------------------------

## ⭐ Acknowledgement

This project was completed as a business-oriented data analysis
practical focused on applying SQL and Power BI to a realistic airline
route profitability case study.

If you find this project useful, feel free to ⭐ the repository.

------------------------------------------------------------------------

**Disclaimer:** All company and dataset references in this project are
used for educational and portfolio demonstration purposes. SkyRoutes
Airlines is a case-study scenario, and the results should not be treated
as actual company performance.

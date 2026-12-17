create database SkyRoutesDB;

use SkyRoutesDB;

/* Display First 10 records */
select * from  airlineroutes limit 10;

/* Count total flights */
select count(*) as Total_Flights from airlineroutes;

/* Check all columns */
describe airlineroutes;

/* Check missing values */
select
    sum(FlightID IS NULL) as Missing_FlightID,
    sum(RouteCode IS NULL) as Missing_RouteCode,
    sum(Revenue IS NULL) as Missing_Revenue,
    sum(OperationalCost IS NULL) as Missing_Cost
from airlineroutes;

/* 
1. List top 10 most frequent routes based on number of flights.
*/
select
    RouteCode,
    count(FlightID) as Total_Flights
from AirlineRoutes group by RouteCode order by Total_Flights desc limit 10;

/*
2. Calculate average revenue, cost, and profit per route.
*/
select
    RouteCode,
    round(avg(Revenue), 2) as Average_Revenue,
    round(avg(OperationalCost), 2) as Average_Cost,
    round(avg(Revenue - OperationalCost), 2) as Average_Profit
from AirlineRoutes group by RouteCode order by Average_Profit desc;

/*
3.Identify underperforming routes where average profit is negative.
*/
select
    RouteCode,
    round(avg(Revenue), 2) as Average_Revenue,
    round(avg(OperationalCost), 2) as Average_Cost,
    round(avg(Revenue - OperationalCost), 2) as Average_Profit 
from AirlineRoutes group by RouteCode having avg(Revenue - OperationalCost) < 0 order by Average_Profit asc;

/*
4.Calculate seat occupancy % for each route.
*/
select
    RouteCode,
    sum(SeatsAvailable) as Total_Seats,
    sum(SeatsSold) as Total_Seats_Sold,
    round(
        sum(SeatsSold) * 100.0 /
        NULLIF(sum(SeatsAvailable), 0),
        2) as Occupancy_Percentage
from AirlineRoutes group by RouteCode order by Occupancy_Percentage desc;

/*
5.Extract monthly trend of profit per route.
*/
select
    FlightMonth,
    RouteCode,
    round(sum(Revenue), 2) as Total_Revenue,
    round(sum(OperationalCost), 2) as Total_Cost,
    round(sum(Revenue - OperationalCost), 2) as Monthly_Profit
from AirlineRoutes group by FlightMonth, RouteCode order by FlightMonth, RouteCode;

/*
6.Compare profitability of domestic vs international routes.
*/
select
    RouteType,
    count(FlightID) as Total_Flights,
    round(sum(Revenue), 2) as Total_Revenue,
    round(sum(OperationalCost), 2) as Total_Cost,
    round(sum(Revenue - OperationalCost), 2) as Total_Profit,
    round(avg(Revenue - OperationalCost), 2) as Average_Profit
from AirlineRoutes group by RouteType order by Total_Profit desc;

/*
7.Rank routes based on revenue per minute of flight duration.
*/
SELECT
    RouteCode,
    SUM(Revenue) AS Total_Revenue,
    SUM(FlightDurationMins) AS Total_Duration,
    ROUND(
        SUM(Revenue) /
        NULLIF(SUM(FlightDurationMins), 0),
        2
    ) AS Revenue_Per_Minute,
    RANK() OVER (
        ORDER BY
        SUM(Revenue) /
        NULLIF(SUM(FlightDurationMins), 0) DESC
    ) AS Route_Rank
FROM AirlineRoutes
GROUP BY RouteCode
ORDER BY Route_Rank;

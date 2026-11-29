### **Q.** The city operations lead wants a summary of completed trips (trip_status = 'completed') grouped by `city` and `vehicle_type`. Write a single `SELECT` query that returns:

  * city

  * vehicle_type

  * completed_trips (total number of completed trips in that group)

  * total_fare_inr (sum of fare_inr for completed trips in that group)

  * avg_distance_km (average distance_km for completed trips in that group)

**Business Rules:**

  1. Only analyze completed trips (`trip_status = 'completed'`).

  2. Group results by `city` and `vehicle_type`.

  3. Only include groups that have at least 2 completed trips.

  4. Sort the final output by `total_fare_inr` from highest to lowest.

--- 

### Two Quick Coach Notes

1. Execution order (`WHERE` before `GROUP BY` / `HAVING`):
   Filtering `trip_status = 'completed'` in `WHERE` first is clean and efficient—you discard non-completed rows before aggregating 
   instead of grouping noise and filtering later.

2. Rounding/formatting in analytics:
   Raw `AVG(distance_km)` `(16.1, 9.2, 6.1, 6.35, 4.8)` is exact here, and in real reporting you'll often wrap averages 
   in `ROUND(AVG(distance_km), 2)` once you want presentation-ready decimals.
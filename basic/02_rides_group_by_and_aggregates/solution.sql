SELECT 
  city,
  vehicle_type,
  COUNT(trip_id) AS completed_trips,
  SUM(fare_inr) AS total_fare_inr,
  ROUND(AVG(distance_km), 2) AS avg_distance_km
FROM trips
WHERE trip_status = 'completed'
GROUP BY city, vehicle_type
HAVING  COUNT(trip_id) >= 2
ORDER BY total_fare_inr DESC;

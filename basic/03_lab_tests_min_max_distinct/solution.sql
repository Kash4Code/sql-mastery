SELECT 
  panel_name,
  COUNT(DISTINCT test_id) AS completed_count,
  MIN(price_inr) AS min_price_inr,
  MAX(price_inr) AS max_price_inr,
  MIN(turnaround_hours) AS fastest_tat_hours,
  MAX(turnaround_hours) AS slowest_tat_hours
FROM lab_tests
WHERE test_status = 'completed'
GROUP BY panel_name 
HAVING COUNT(DISTINCT test_id) >= 2
ORDER BY slowest_tat_hours DESC, panel_name  ASC  
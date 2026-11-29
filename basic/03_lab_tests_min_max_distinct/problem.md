### **Q.** The clinical operations team wants to inspect completed tests (test_status = 'completed') by panel_name to understand pricing spread, turnaround speed, and volume. Write a single SELECT query that returns:

  * `panel_name`

  * `completed_count` (number of completed tests for that panel)

  * `min_price_inr` (lowest `price_inr` for completed tests in that panel)

  * `max_price_inr` (highest `price_inr` for completed tests in that panel)

  * `fastest_tat_hrs` (smallest `turnaround_hours` for completed tests in that panel)

  * `slowest_tat_hrs` (largest `turnaround_hours` for completed tests in that panel)


  Business Rules: 

  1. Include only `completed` tests (`test_status = 'completed'`) 

  2. Group by `panel_name`

  3. Only include panels with `completed_count` >= 2

  4. Sort the final output by `slowest_tat_hrs` descending, then `panel_name` ascending for ties 
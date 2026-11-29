### **Q.** The finance and growth ops team wants a clean list of **valid paid customer orders** from the first half of October 2026 for a quick audit. Write a single `SELECT` query that returns:

* order_id

* customer_code

* city

* gross_amount

* discount_amount

 **Business Rules:**

1. Exclude internal test accounts (any customer_code starting with TEST-).

2.   Only include orders whose order_status is delivered.

3. Only include orders where payment has actually been received (paid_at is present).

4. Only include orders placed between 2026-10-01 and 2026-10-12 (inclusive).

5. Only include orders from Bengaluru, Mumbai, or Chennai, AND where no coupon was applied (discount_amount is either missing or 0).

6. Sort the output by gross_amount from highest to lowest; if two orders tie on gross_amount, show the earlier order_date first.

---

### Two Quick Coach Notes to Tighten Production Habits
  * Prefix match vs. substring match (`'TEST-%'` vs. `'%TEST-%'`):
Rule 1 says starting with TEST-. customer_code NOT LIKE 'TEST-%' matches the exact requirement (and is index-friendly in Postgres when a prefix index exists). Using %TEST-% also filters out codes like X-TEST-01—safe here, but in production a leading % can hide edge cases or prevent prefix index usage.

  * Grouping OR conditions `((...))`:
Great job wrapping discount_amount IS NULL OR discount_amount = 0 in parentheses! Because AND has higher operator precedence than OR, leaving parentheses off there is one of the most common SQL bugs in real life. Also, in PostgreSQL, unquoted Orders folds to lowercase orders (which works here because the table was created lowercase), though matching the exact identifier case (orders) is cleaner style.
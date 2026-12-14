'''「受注0件」って何？　用のSQLです。'''

# 最初にClaudeが書いたコード
SELECT COUNT(*) AS no_order_customers
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

# 確認用に書いたコード
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

# 副問合せを入れたコード
SELECT COUNT(*) AS no_order_customers
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
    AND o.is_cancelled = FALSE
);
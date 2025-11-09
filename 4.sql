CREATE TABLE OrderInfo (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total NUMERIC(10,2),
    status VARCHAR(20)
);

INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(1, '2024-10-05', 350000.00, 'Completed'),
(2, '2024-10-12', 750000.00, 'Pending'),
(3, '2024-10-18', 1200000.00, 'Completed'),
(4, '2024-11-01', 450000.00, 'Cancelled'),
(5, '2024-11-05', 900000.00, 'Completed');

SELECT * FROM OrderInfo
WHERE total > 500000.00;

SELECT * FROM OrderInfo
WHERE order_date >= '2024-10-01'
  AND order_date <= '2024-10-31';

SELECT * FROM OrderInfo
WHERE status != 'Completed';

SELECT * FROM OrderInfo
ORDER BY order_date DESC, id DESC 
LIMIT 2;

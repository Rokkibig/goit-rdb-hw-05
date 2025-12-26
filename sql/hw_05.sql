USE goit_rdb_hw_03;

-- -----------------------------------------------------
-- 1. Subquery у SELECT
-- Показати order_details і для кожного рядка додати
-- customer_id з таблиці orders
-- -----------------------------------------------------
SELECT
    od.*,
    (
        SELECT o.customer_id
        FROM orders o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM order_details od;


-- -----------------------------------------------------
-- 2. Subquery у WHERE
-- Показати order_details лише для замовлень,
-- де shipper_id = 3
-- -----------------------------------------------------
SELECT *
FROM order_details od
WHERE od.order_id IN (
    SELECT o.id
    FROM orders o
    WHERE o.shipper_id = 3
);


-- -----------------------------------------------------
-- 3. Subquery у FROM
-- Вибрати записи з quantity > 10,
-- знайти середнє значення quantity,
-- групувати за order_id
-- -----------------------------------------------------
SELECT
    sub.order_id,
    AVG(sub.quantity) AS avg_quantity
FROM (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
) AS sub
GROUP BY sub.order_id;


-- -----------------------------------------------------
-- 4. Те саме, але з використанням WITH (CTE)
-- -----------------------------------------------------
WITH temp AS (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


-- -----------------------------------------------------
-- 5. Функція з двома FLOAT параметрами
-- Ділить перший параметр на другий
-- -----------------------------------------------------
DROP FUNCTION IF EXISTS divide_float;

DELIMITER $$

CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN a / b;
END$$

DELIMITER ;

-- Використання функції
SELECT
    id,
    quantity,
    divide_float(quantity, 2) AS divided_quantity
FROM order_details;
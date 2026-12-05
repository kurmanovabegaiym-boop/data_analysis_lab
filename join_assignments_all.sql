-- INNER JOIN

-- Задание 1. Анализ заказов клиентов
SELECT c.customer_name, c.city, o.order_id, o.order_date, o.status, o.discount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'completed' AND o.order_date >= '2025-01-01' AND c.city <> 'Osh'
ORDER BY o.order_date DESC
LIMIT 5;

-- Задание 2. Анализ платежей клиентов
SELECT c.customer_name, o.order_id, p.payment_method, p.payment_status, p.amount, p.payment_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid' AND p.amount > 1000 AND p.payment_method <> 'cash'
ORDER BY p.payment_date DESC;

-- Задание 3. Анализ товаров и категорий
SELECT p.product_name, c.category_name, p.price, p.stock_quantity
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
WHERE p.price > 1000 AND p.stock_quantity < 20
ORDER BY p.price DESC;

-- Задание 4. Анализ состава заказов
SELECT o.order_id, o.order_date, p.product_name, oi.quantity, oi.unit_price
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.order_date >= '2025-01-01' AND oi.quantity > 1
ORDER BY o.order_id;

-- Задание 5. Анализ заказов клиентов с платежами
SELECT c.customer_name, c.city, o.order_id, o.status, p.payment_method, p.amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid' AND p.amount > 5000 AND o.status = 'completed'
ORDER BY p.amount DESC;


-- LEFT JOIN

-- Задание 1. Полный список клиентов и их заказов
SELECT c.customer_name, c.city, o.order_id, o.order_date, o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name ASC, o.order_date DESC;

-- Задание 2. Поиск клиентов без заказов
SELECT c.customer_id, c.customer_name, c.city, c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_name;

-- Задание 3. Все категории и количество товаров
SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;

-- Задание 4. Все заказы и их платежи
SELECT o.order_id, o.order_date, o.status, p.payment_id, p.payment_method, p.payment_status, p.amount
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
ORDER BY o.order_date DESC;

-- Задание 5. Поиск товаров без заказов
SELECT p.product_id, p.product_name, p.category_id, p.price
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.price DESC;

-- Задание 6. Анализ активности всех клиентов
SELECT c.customer_name, c.city, COUNT(o.order_id) AS total_orders,
       ROUND(AVG(o.discount), 2) AS average_discount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_orders DESC;

-- Задание 7. Анализ всех товаров и их продаж
SELECT p.product_name, p.price,
       COALESCE(SUM(oi.quantity), 0) AS total_quantity,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_sales DESC;


-- RIGHT JOIN

-- Задание 1. Все заказы и данные клиентов
SELECT c.customer_name, c.city, o.order_id, o.order_date, o.status, o.discount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- Задание 2. Все платежи и данные заказов
SELECT p.payment_id, p.payment_date, p.payment_method, p.payment_status, p.amount,
       o.order_id, o.order_date, o.status
FROM orders o
RIGHT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;

-- Задание 3. Все товары и информация об их категориях
SELECT p.product_id, p.product_name, c.category_name, p.price, p.stock_quantity
FROM categories c
RIGHT JOIN products p ON c.category_id = p.category_id
WHERE p.price > 1000
ORDER BY p.price DESC;

-- Задание 4. Все категории и количество товаров
SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM products p
RIGHT JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;

-- Задание 5. Все товары и информация о продажах
SELECT p.product_name, p.price,
       COALESCE(SUM(oi.quantity), 0) AS total_quantity,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM order_items oi
RIGHT JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_sales DESC;

-- Задание 6. Все клиенты и количество завершённых заказов
SELECT c.customer_name, c.city, COUNT(o.order_id) AS completed_orders
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id AND o.status = 'completed'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY completed_orders;

-- Задание 7. Все платежи и информация о клиентах
SELECT c.customer_name, c.city, o.order_id, p.payment_id,
       p.payment_method, p.payment_status, p.amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id
RIGHT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
ORDER BY p.amount DESC;


-- FULL OUTER JOIN

-- Задание 1. Полное сравнение клиентов и заказов
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.order_date, o.status
FROM customers c
FULL OUTER JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name, o.order_date;

-- Задание 2. Полное сравнение категорий и товаров
SELECT c.category_id, c.category_name, p.product_id, p.product_name, p.price
FROM categories c
FULL OUTER JOIN products p ON c.category_id = p.category_id
ORDER BY c.category_name;

-- Задание 3. Сравнение заказов и платежей
SELECT o.order_id, o.order_date, o.status, p.payment_id, p.payment_date,
       p.payment_status, p.amount
FROM orders o
FULL OUTER JOIN payments p ON o.order_id = p.order_id
ORDER BY o.order_date;

-- Задание 4. Поиск записей без соответствий
SELECT c.customer_id, c.customer_name, o.order_id, o.order_date
FROM customers c
FULL OUTER JOIN orders o ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL OR o.order_id IS NULL;

-- Задание 5. Полное сравнение товаров и продаж
SELECT p.product_id, p.product_name, oi.order_item_id, oi.order_id, oi.quantity, oi.unit_price
FROM products p
FULL OUTER JOIN order_items oi ON p.product_id = oi.product_id
ORDER BY p.product_name;

-- Задание 6. Статистика товаров по категориям
SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM categories c
FULL OUTER JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products;

-- Задание 7. Проверка активности клиентов
SELECT c.customer_name, o.order_id, o.status,
       CASE WHEN o.order_id IS NULL THEN 'No orders'
            ELSE 'Has orders'
       END AS customer_activity
FROM customers c
FULL OUTER JOIN orders o ON c.customer_id = o.customer_id;

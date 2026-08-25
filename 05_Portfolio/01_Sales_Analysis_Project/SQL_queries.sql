--Запрос 1 — Посмотреть данные (проверка)
SELECT * 
FROM Superstore 
LIMIT 10;

--Запрос 2 — Выручка по категориям
SELECT 
    Category,
    SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

--Запрос 3 — Топ-10 товаров по прибыли + маржинальность
SELECT 
    [Sub-Category],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    (SUM(Profit) / SUM(Sales)) * 100 AS Margin_Percent
FROM Superstore
GROUP BY [Sub-Category]
ORDER BY Total_Profit DESC
LIMIT 10;

--Запрос 4 — Продажи по месяцам
SELECT 
    SUBSTR([Order Date], 1, 7) AS Month,
    SUM(Sales) AS Monthly_Sales
FROM Superstore
WHERE [Order Date] IS NOT NULL 
  AND LENGTH([Order Date]) > 5
GROUP BY Month
ORDER BY Month;

--Запрос 5 — Средняя прибыль по регионам
SELECT 
    Region,
    AVG(Profit) AS Avg_Profit
FROM Superstore
GROUP BY Region;

--Запрос 6 — Количество заказов по сегментам
SELECT 
    Segment,
    COUNT(*) AS Order_Count
FROM Superstore
GROUP BY Segment;

--Запрос 7 — Товары с убытком (HAVING)
SELECT 
    [Sub-Category],
    SUM(Profit) AS Total_Profit
FROM Superstore
GROUP BY [Sub-Category]
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC;

--Запрос 8 — Топ-10 клиентов по выручке
SELECT 
    [Customer Name],
    SUM(Sales) AS Total_Sales,
    COUNT([Order ID]) AS Orders_Count
FROM Superstore
GROUP BY [Customer Name]
ORDER BY Total_Sales DESC
LIMIT 10;


-- Ранг подкатегорий внутри каждой категории
SELECT 
    Category,
    [Sub-Category],
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    (SUM(Profit) / SUM(Sales)) * 100 AS Margin_Percent,
    COUNT(DISTINCT [Order ID]) AS Order_Count,
    AVG(Sales) AS Avg_Order_Value,
    RANK() OVER (PARTITION BY Category ORDER BY SUM(Profit) DESC) AS Rank_In_Category,
    CASE 
        WHEN (SUM(Profit) / SUM(Sales)) * 100 >= 30 THEN 'A (Высокая)'
        WHEN (SUM(Profit) / SUM(Sales)) * 100 >= 15 THEN 'B (Средняя)'
        ELSE 'C (Низкая)'
    END AS Margin_ABC
FROM Superstore
WHERE [Order Date] IS NOT NULL
GROUP BY Category, [Sub-Category], Region
ORDER BY Category, Total_Profit DESC;

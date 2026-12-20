CREATE DATABASE [Cart Abandonment Pattern]


SELECT * FROM dbo.[Cleaned Cart Abandonment Pattern]

SELECT COUNT(*) AS [Total Rows] FROM dbo.[Cleaned Cart Abandonment Pattern]


---Understanding overall dataset
SELECT
    COUNT(*) AS Total_Events,
    COUNT(DISTINCT user_id) AS Unique_Users,
    COUNT(DISTINCT user_session) AS Unique_Sessions,
    COUNT(DISTINCT product_id) AS Unique_Products,
    COUNT(DISTINCT category_id) AS Unique_Categories,
    COUNT(DISTINCT brand) AS Unique_Brands
FROM dbo.[Cleaned Cart Abandonment Pattern]


---Drop percentage in each step
SELECT event_type AS [Funnel Stage], COUNT(user_id) AS [Total Events], ROUND(COUNT(user_id) * 100 / (SELECT COUNT(user_id) FROM dbo.[Cleaned Cart Abandonment Pattern]), 2) AS Percentages
FROM dbo.[Cleaned Cart Abandonment Pattern]
GROUP BY event_type
ORDER BY event_type DESC

SELECT
    event_type,
    COUNT(*) AS Total_Events,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) AS Event_Percentage
FROM dbo.[Cleaned Cart Abandonment Pattern]
GROUP BY event_type;

---Top 10 products by revenue
SELECT TOP 10
    product_id,
    MAX(category_code) AS Category,
    MAX(brand) AS Brand,
    SUM(price) AS Total_Revenue,
    COUNT(*) AS Purchase_Events

FROM dbo.Ecommerce_Events
WHERE LOWER(event_type) = 'purchase'
GROUP BY product_id
ORDER BY Total_Revenue DESC;




---Activity By Month
SELECT
    Month,
    COUNT(*) AS Total_Events,
    COUNT(DISTINCT user_id) AS Active_Users,
    COUNT(DISTINCT user_session) AS Total_Sessions
FROM dbo.[Cleaned Cart Abandonment Pattern]
GROUP BY Month


---Activity By Day
SELECT
    Time_of_Day,
    COUNT(*) AS Total_Events,
    COUNT(DISTINCT user_session) AS Total_Sessions
FROM dbo.[Cleaned Cart Abandonment Pattern]
GROUP BY Time_of_Day
ORDER BY Total_Events DESC;


---Activity By Weekday
SELECT
    Day,
    COUNT(*) AS Total_Events,
    COUNT(DISTINCT user_id) AS Active_Users
FROM dbo.[Cleaned Cart Abandonment Pattern]
GROUP BY Day
ORDER BY Total_Events DESC;


---Revenue and purchase metrics
SELECT
    SUM(CASE
        WHEN LOWER(event_type) = 'purchase'
        THEN price ELSE 0
    END) AS Total_Revenue,

    SUM(CASE
        WHEN LOWER(event_type) = 'purchase'
        THEN 1 ELSE 0
    END) AS Total_Purchases,

    COUNT(DISTINCT CASE
        WHEN LOWER(event_type) = 'purchase'
        THEN user_id
    END) AS Purchasing_Customers,

    AVG(CASE
        WHEN LOWER(event_type) = 'purchase'
        THEN price
    END) AS Average_Order_Value

FROM [Cleaned Cart Abandonment Pattern]


---Rank customer by revenue
WITH Customer_Revenue AS (
    SELECT
        user_id,
        SUM(price) AS Total_Revenue

    FROM dbo.[Cleaned Cart Abandonment Pattern]
    WHERE event_type = 'purchase'
    GROUP BY user_id
)

SELECT TOP 10
    user_id,
    Total_Revenue,

    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank

FROM Customer_Revenue;


---customers who view products but never purchase
WITH Customer_Activity AS (
    SELECT
        user_id,

        COUNT(CASE
            WHEN event_type = 'View' THEN 1
            ELSE 0
        END) AS Has_Viewed,
        COUNT(CASE
            WHEN event_type = 'Cart' THEN 1
            ELSE 0
        END) AS Has_Item_In_Cart

    FROM [Cleaned Cart Abandonment Pattern]
    GROUP BY user_id
)

SELECT *
FROM Customer_Activity
WHERE Has_Viewed > 2 AND Has_Item_In_Cart > 0


----Product Convertion Rate

WITH Product_Activity AS (
    SELECT
        product_id,

        COUNT(DISTINCT CASE
            WHEN LOWER(event_type) = 'view'
            THEN user_session
        END) AS Viewing_Sessions,

        COUNT(DISTINCT CASE
            WHEN LOWER(event_type) = 'purchase'
            THEN user_session
        END) AS Purchasing_Sessions

    FROM dbo.Ecommerce_Events
    GROUP BY product_id
)

SELECT
    product_id,
    Viewing_Sessions,
    Purchasing_Sessions,

    ROUND(
        Purchasing_Sessions * 100.0 /
        NULLIF(Viewing_Sessions, 0),
        2
    ) AS Product_Conversion_Rate

FROM Product_Activity
WHERE Viewing_Sessions > 0
ORDER BY Product_Conversion_Rate DESC;

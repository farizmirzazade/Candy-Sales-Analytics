/* ======================================================================
   CANDY CO. SATIŞ ANALİZİ — SQL SORĞULARI
   Verilənlər bazası: candy_sales.db  (SQLite)
   Əsas cədvəl: candy_sales  (təmizlənmiş və zənginləşdirilmiş fakt cədvəli)
   Əlavə cədvəllər: factories, targets
   ====================================================================== */


/* ----------------------------------------------------------------------
   1) Hər bir region üzrə satış həcmini, ümumi gəliri və qazancı hesablayın
   ---------------------------------------------------------------------- */
SELECT
    Region,
    COUNT(DISTINCT "Order ID")     AS Order_Count,
    SUM(Units)                     AS Total_Units_Sold,
    ROUND(SUM(Sales), 2)           AS Total_Revenue,
    ROUND(SUM("Gross Profit"), 2)  AS Total_Profit,
    ROUND(SUM("Gross Profit") * 100.0 / SUM(Sales), 2) AS Profit_Margin_Pct
FROM candy_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;


/* ----------------------------------------------------------------------
   2) Aylar üzrə satış trendini çıxarın və ən yüksək satış dövrünü müəyyən edin
   ---------------------------------------------------------------------- */
-- 2a) İl-ay üzrə xronoloji trend
SELECT
    "Order YearMonth" AS Year_Month,
    COUNT(DISTINCT "Order ID") AS Order_Count,
    ROUND(SUM(Sales), 2)       AS Total_Sales
FROM candy_sales
GROUP BY "Order YearMonth"
ORDER BY "Order YearMonth";

-- 2b) Mövsümi görünüş: bütün illər üzrə ay-ay cəmlənmiş satış (ən yüksək dövrü tapmaq üçün)
SELECT
    "Order Month"      AS Month_Num,
    "Order Month Name" AS Month_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM candy_sales
GROUP BY "Order Month", "Order Month Name"
ORDER BY Total_Sales DESC;


/* ----------------------------------------------------------------------
   3) Satışların 80%-ni təmin edən məhsulları müəyyən edin (Pareto / ABC analizi)
   ---------------------------------------------------------------------- */
WITH product_sales AS (
    SELECT
        "Product Name",
        SUM(Sales) AS Product_Sales
    FROM candy_sales
    GROUP BY "Product Name"
),
ranked AS (
    SELECT
        "Product Name",
        Product_Sales,
        SUM(Product_Sales) OVER (ORDER BY Product_Sales DESC) AS Running_Total,
        SUM(Product_Sales) OVER ()                            AS Grand_Total
    FROM product_sales
)
SELECT
    "Product Name",
    ROUND(Product_Sales, 2)                              AS Sales,
    ROUND(Running_Total * 100.0 / Grand_Total, 1)         AS Cumulative_Pct
FROM ranked
ORDER BY Product_Sales DESC;
-- Qeyd: nəticədə Cumulative_Pct sütunu 80-ə çatana qədər olan sətirlər
-- "satışların 80%-ni təmin edən əsas məhsullar" hesab olunur (Pareto prinsipi).


/* ----------------------------------------------------------------------
   4) Satış hədəfi (Target) ilə real satış arasındakı fərqi bölmə üzrə göstərin
   ---------------------------------------------------------------------- */
SELECT
    cs.Division,
    ROUND(SUM(cs.Sales), 2)                                       AS Actual_Sales,
    t.Target,
    ROUND(SUM(cs.Sales) - t.Target, 2)                            AS Difference,
    ROUND(SUM(cs.Sales) * 100.0 / t.Target, 1)                    AS Achievement_Pct
FROM candy_sales cs
JOIN targets t ON cs.Division = t.Division
GROUP BY cs.Division, t.Target
ORDER BY Achievement_Pct DESC;


/* ----------------------------------------------------------------------
   5) Ən çox gəlir gətirən 5 zip kodu və bu kodların əhali sıxlığını tapın
   ---------------------------------------------------------------------- */
SELECT
    "Postal Code"                          AS Zip_Code,
    City,
    "State/Province"                       AS State,
    ROUND(SUM(Sales), 2)                   AS Total_Sales,
    ROUND(AVG("Zip Population"), 0)        AS Population,
    ROUND(AVG("Zip Density"), 1)           AS Density_per_sqmi
FROM candy_sales
WHERE "Country/Region" = 'United States'
GROUP BY "Postal Code", City, "State/Province"
ORDER BY Total_Sales DESC
LIMIT 5;


/* ----------------------------------------------------------------------
   6) Müxtəlif göndərmə metodları üzrə ortalama çatdırılma müddətini
      və satış performansını müqayisə edin
   ---------------------------------------------------------------------- */
SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID")        AS Order_Count,
    ROUND(AVG("Delivery Days"), 2)    AS Avg_Delivery_Days,
    ROUND(SUM(Sales), 2)              AS Total_Sales,
    ROUND(AVG(Sales), 2)              AS Avg_Sales_Per_Line,
    ROUND(SUM("Gross Profit"), 2)     AS Total_Profit
FROM candy_sales
GROUP BY "Ship Mode"
ORDER BY Avg_Delivery_Days;

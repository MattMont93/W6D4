-- CONSEGNA 1
-- JOIN
/*SELECT P.EnglishProductName, 
S.EnglishProductSubcategoryName
FROM adventureworksdw2020.dimproduct AS P
 JOIN adventureworksdw2020.dimproductsubcategory AS S
ON
P.ProductSubcategoryKey = S.ProductSubcategoryKey
GROUP BY P.EnglishProductName, S.EnglishProductSubcategoryName
ORDER BY P.EnglishProductName*/
-- CONSEGNA 2
-- JOIN
/*SELECT P.EnglishProductName, 
S.EnglishProductSubcategoryName,
F.EnglishProductCategoryName
FROM adventureworksdw2020.dimproduct AS P
JOIN adventureworksdw2020.dimproductsubcategory AS S
ON
P.ProductSubcategoryKey = S.ProductSubcategoryKey
JOIN adventureworksdw2020.dimproductcategory AS F
ON S.ProductCategoryKey = F.ProductCategoryKey
GROUP BY P.EnglishProductName, S.EnglishProductSubcategoryName, F.EnglishProductCategoryName
ORDER BY P.EnglishProductName*/
-- CONSEGNA 3
-- JOIN
/*SELECT  P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
INNER JOIN adventureworksdw2020.factresellersales AS L
ON L.ProductKey = P.ProductKey
GROUP BY P.EnglishProductName*/
-- SUBQUERY
/*SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
WHERE P.ProductKey 
IN 
(SELECT L.ProductKey
FROM adventureworksdw2020.factresellersales AS L)
GROUP BY P.EnglishProductName*/
-- CONSEGNA 4
-- JOIN
/*SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
LEFT JOIN adventureworksdw2020.factresellersales AS L
ON L.ProductKey = P.ProductKey
WHERE L.ProductKey IS NULL
AND P.FinishedGoodsFlag = 1
GROUP BY P.EnglishProductName*/
-- SUBQUERY
/*SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
WHERE P.ProductKey 
NOT IN
(SELECT L.ProductKey
FROM adventureworksdw2020.factresellersales AS L)
AND P.FinishedGoodsFlag = 1
GROUP BY P.EnglishProductName*/
-- CONSEGNA 5
-- JOIN
/*SELECT L.SalesOrderNumber, P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
INNER JOIN adventureworksdw2020.factresellersales AS L
ON L.ProductKey = P.ProductKey*/
-- SUBQUERY
/*SELECT L.SalesOrderNumber,
(SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
WHERE L.ProductKey = P.ProductKey) AS 'Product'
FROM adventureworksdw2020.factresellersales AS L*/
-- CONSEGNA 6
-- JOIN
/*SELECT L.SalesOrderNumber, P.EnglishProductName, F.EnglishProductCategoryName
FROM adventureworksdw2020.dimproduct AS P
INNER JOIN adventureworksdw2020.factresellersales AS L
ON L.ProductKey = P.ProductKey
INNER JOIN adventureworksdw2020.dimproductsubcategory as S
ON P.ProductSubcategoryKey = S.ProductSubcategoryKey
INNER JOIN adventureworksdw2020.dimproductcategory AS F
ON S.ProductCategoryKey = F.ProductCategoryKey*/
-- SUBQUERY
/*SELECT L.SalesOrderNumber,
(SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
WHERE P.ProductKey = 
L.ProductKey ) AS 'Product',
 (SELECT F.EnglishProductCategoryName
 FROM adventureworksdw2020.dimproductcategory AS F
 WHERE F.ProductCategoryKey = 
 (SELECT S.ProductCategoryKey
 FROM adventureworksdw2020.dimproductsubcategory AS S
 WHERE S.ProductSubcategoryKey =
 (SELECT P.ProductSubcategoryKey
 FROM adventureworksdw2020.dimproduct AS P
WHERE P.ProductKey = L.ProductKey))) AS 'Categoria'
FROM adventureworksdw2020.factresellersales AS L*/
-- CONSEGNA 7
/*SELECT *
FROM DimReseller */
-- CONSEGNA 8
-- JOIN 
/*SELECT N.ResellerName, G.EnglishCountryRegionName
FROM adventureworksdw2020.dimreseller AS N
JOIN adventureworksdw2020.dimgeography AS G
ON N.GeographyKey = G.GeographyKey
GROUP BY N.ResellerName, G.EnglishCountryRegionName*/
-- SUBQUERY
/*SELECT DISTINCT N.ResellerName, 
(SELECT G.EnglishCountryRegionName
FROM adventureworksdw2020.dimgeography AS G
WHERE N.GeographyKey = G.GeographyKey) AS 'AreaGeografica'
FROM adventureworksdw2020.dimreseller AS N*/
-- CONSEGNA 9
-- JOIN
/*SELECT L.SalesOrderNumber,
L.SalesOrderLineNumber, 
L.OrderDate,
L.UnitPrice,
L.OrderQuantity,
L.TotalProductCost, 
P.EnglishProductName,
F.EnglishProductCategoryName,
N.ResellerName,
G.EnglishCountryRegionName
FROM adventureworksdw2020.factresellersales AS L
JOIN adventureworksdw2020.dimproduct AS P
ON L.ProductKey = P.ProductKey
JOIN adventureworksdw2020.dimproductsubcategory AS S
ON P.ProductSubcategoryKey = S.ProductSubcategoryKey
JOIN adventureworksdw2020.dimproductcategory AS F
ON S.ProductCategoryKey = F.ProductCategoryKey
JOIN adventureworksdw2020.dimreseller AS N
ON L.ResellerKey = N.ResellerKey 
JOIN adventureworksdw2020.dimgeography AS G
ON N.GeographyKey = G.GeographyKey*/
-- SUBQUERY
/*SELECT L.SalesOrderNumber,
L.SalesOrderLineNumber, 
L.OrderDate,
L.UnitPrice,
L.OrderQuantity,
L.TotalProductCost,
(SELECT P.EnglishProductName
FROM adventureworksdw2020.dimproduct AS P
WHERE L.ProductKey = P.ProductKey) AS 'ProductName',
(SELECT F.EnglishProductCategoryName
FROM adventureworksdw2020.dimproductcategory AS F
WHERE F.ProductCategoryKey =
(SELECT S.ProductCategoryKey
FROM adventureworksdw2020.dimproductsubcategory AS S
WHERE S.ProductSubcategoryKey =
(SELECT P.ProductSubcategoryKey
FROM adventureworksdw2020.dimproduct AS P
WHERE P.ProductKey = L.ProductKey))) AS 'ProductCategory',
(SELECT N.ResellerName
FROM adventureworksdw2020.dimreseller AS N
WHERE L.ResellerKey = N.ResellerKey) AS 'ResellerName',
(SELECT G.EnglishCountryRegionName
FROM adventureworksdw2020.dimgeography AS G
WHERE G.GeographyKey =
(SELECT N.GeographyKey
FROM adventureworksdw2020.dimreseller AS N
WHERE L.ResellerKey = N.ResellerKey)) AS 'AreaGeografica'
FROM adventureworksdw2020.factresellersales AS L*/





--1
SELECT NULL AS "prod_id", 
       SUM(ol.quantity) 
FROM orderlines AS ol;

--2
SELECT NULL AS "prod_id", 
       SUM(ol.quantity) 
FROM orderlines AS ol
GROUP BY prod_id
ORDER BY prod_id DESC;

--3 UNION
SELECT NULL AS "prod_id", 
       SUM(ol.quantity) 
FROM orderlines AS ol
UNION
SELECT NULL AS "prod_id", 
       SUM(ol.quantity) 
FROM orderlines AS ol
GROUP BY prod_id
ORDER BY prod_id DESC;

--5 UNION ALL
SELECT NULL AS "prod_id", 
       SUM(ol.quantity)
FROM orderlines AS ol
UNION ALL
SELECT NULL AS "prod_id", 
       SUM(ol.quantity) 
FROM orderlines AS ol
GROUP BY prod_id
ORDER BY prod_id DESC;




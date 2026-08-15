
mysql> SELECT * FROM ORDERS WHERE TOTAL_AMOUNT>2000 ORDER BY ORDER_DATE DESC;
+----------+-------------+------------+--------------+
| ORDER_ID | CUSTOMER_ID | ORDER_DATE | TOTAL_AMOUNT |
+----------+-------------+------------+--------------+
|      103 |           1 | 2026-08-10 |      3200.00 |
|      101 |           1 | 2026-08-01 |      2500.00 |
+----------+-------------+------------+--------------+
2 rows in set (0.06 sec)

mysql> SELECT C.NAME,SUM(O.TOTAL_AMUNT) AS TOTAL_SPENT FROM CUSTOMERS C JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID GROUP BY C.NAME;
ERROR 1054 (42S22): Unknown column 'O.TOTAL_AMUNT' in 'field list'
mysql> SELECT C.NAME,SUM(O.TOTAL_AMOUNT) AS TOTAL_SPENT FROM CUSTOMERS C JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID GROUP BY C.NAME;
+-------+-------------+
| NAME  | TOTAL_SPENT |
+-------+-------------+
| AMIT  |     5700.00 |
| PRIYA |     1800.00 |
+-------+-------------+
2 rows in set (0.07 sec)

mysql> SELECT C.NAME,O.ORDER_ID,O.TOTAL_AMOUNT FROM CUSTOMERS C INNER JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;
+-------+----------+--------------+
| NAME  | ORDER_ID | TOTAL_AMOUNT |
+-------+----------+--------------+
| AMIT  |      101 |      2500.00 |
| AMIT  |      103 |      3200.00 |
| PRIYA |      102 |      1800.00 |
+-------+----------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT C.NAME,COUNT(O.ORDER_ID)AS TOTAL_ORDERS FROM CUSTOMERS C LEFT JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID GROUP BY C.NAME;
+-------+--------------+
| NAME  | TOTAL_ORDERS |
+-------+--------------+
| AMIT  |            2 |
| PRIYA |            1 |
| RAHUL |            0 |
+-------+--------------+
3 rows in set (0.06 sec)

mysql> SELECT PRODUCT_NAME FROM PRODUCTS WHERE PRICE>(SELECT AVG(PRICE)FROM PRODUCTS);
+--------------+
| PRODUCT_NAME |
+--------------+
| LAPTOP       |
+--------------+
1 row in set (0.00 sec)

mysql> CREATE VIEW SALES_SUMMARY AS SELECT P.CATEGORY,SUM(OI.QUANTITY*OI.PRICE) AS REVENUE FROM PRODUCTS P JOIN ORDER_ITEMS OI ON P.PRODUCT_ID=OI.PRODUCT_ID GROUP BY P.CATEGORY;
Query OK, 0 rows affected (0.08 sec)

mysql> SELECT *FROM SALES_SUMMARY;
+-------------+----------+
| CATEGORY    | REVENUE  |
+-------------+----------+
| ELECTRONICS | 73200.00 |
| FASHION     |  1200.00 |
+-------------+----------+
2 rows in set (0.00 sec)

mysql> CREATE INDEX IDX_ORDERS_CUSTOMER ON ORDERS(CUSTOMER_ID);
Query OK, 0 rows affected (0.17 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql>


























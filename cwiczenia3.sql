SELECT *
FROM user u
WHERE EXISTS (
    SELECT 1
    FROM `order` o
    WHERE o.ord_usr_id = u.usr_id
);

SELECT *
FROM user u
WHERE NOT EXISTS (
    SELECT 1
    FROM `order` o
    WHERE o.ord_usr_id = u.usr_id
);

SELECT
    ori_ord_id,
    SUM(ori_qty * ori_price) AS wartosc_zamowienia
FROM order_drug
GROUP BY ori_ord_id
HAVING SUM(ori_qty * ori_price) > (
    SELECT AVG(wartosc)
    FROM (
        SELECT SUM(ori_qty * ori_price) AS wartosc
        FROM order_drug
        GROUP BY ori_ord_id
    ) AS srednia
);

SELECT
    d.drg_id,
    d.drg_name,
    od.ori_price,
    (
        SELECT AVG(ori_price)
        FROM order_drug
    ) AS srednia_cena
FROM drug d
JOIN order_drug od ON d.drg_id = od.ori_drg_id
WHERE od.ori_price > (
    SELECT AVG(ori_price)
    FROM order_drug
);

SELECT
    ori_ord_id,
    SUM(ori_qty * ori_price) AS wartosc_zamowienia,
    CASE
        WHEN SUM(ori_qty * ori_price) > 100 THEN 'DUZE'
        ELSE 'MALE'
    END AS typ_zamowienia
FROM order_drug
GROUP BY ori_ord_id;

SELECT
    u.usr_id,
    u.usr_name,
    u.usr_surname
FROM user u
WHERE EXISTS (
    SELECT 1
    FROM `order` o
    JOIN order_drug od ON o.ord_id = od.ori_ord_id
    WHERE o.ord_usr_id = u.usr_id
    GROUP BY o.ord_id
    HAVING COUNT(DISTINCT od.ori_drg_id) > 1
);
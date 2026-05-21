SELECT
    o.ord_id,
    d.drg_name,
    od.ori_qty,
    od.ori_price
FROM order_drug od
JOIN `order` o ON od.ori_ord_id = o.ord_id
JOIN drug d ON od.ori_drg_id = d.drg_id;
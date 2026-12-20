select * from (select *, dense_RANK() OVER ( ORDER BY AMOUNT desc)  as RN
FROM cloud_costs ) where rn = 5

-- part of a query repo
-- query name: reCLAMM: Daily Volume USD
-- query link: https://dune.com/queries/6952970

WITH reclamm_pools AS (
    SELECT DISTINCT pool_address
    FROM balancer.liquidity
    WHERE LOWER(pool_type) = 'reclamm'
)

SELECT 
    COALESCE(SUM(t.amount_usd), 0) AS daily_volume_usd
FROM dex.trades t
INNER JOIN reclamm_pools r 
    ON t.project_contract_address = r.pool_address
WHERE t.project = 'balancer' 
AND t.block_time >= CURRENT_DATE
-- part of a query repo
-- query name: reCLAMM: Historical Volume USD
-- query link: https://dune.com/queries/6952968

WITH reclamm_pools AS (
    SELECT DISTINCT pool_address
    FROM balancer.liquidity
    WHERE LOWER(pool_type) = 'reclamm'
)

SELECT 
    SUM(t.amount_usd) AS all_time_volume_usd
FROM dex.trades t
INNER JOIN reclamm_pools r 
    ON t.project_contract_address = r.pool_address
WHERE t.project = 'balancer' 
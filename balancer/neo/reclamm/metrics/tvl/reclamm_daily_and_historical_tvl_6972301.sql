-- part of a query repo
-- query name: reCLAMM: Daily and Historical TVL
-- query link: https://dune.com/queries/6972301


SELECT 
    day, 
    SUM(protocol_liquidity_usd) as reclamm_tvl
FROM balancer.liquidity
WHERE LOWER(pool_type) = 'reclamm'
GROUP BY 1
ORDER BY 1 DESC
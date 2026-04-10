-- part of a query repo
-- query name: reCLAMM: Volume TVL Ratio
-- query link: https://dune.com/queries/6973083

WITH reclamm_pools AS (
    SELECT DISTINCT blockchain, pool_address
    FROM balancer.liquidity
    WHERE LOWER(pool_type) = 'reclamm'
),

daily_tvl AS (
    SELECT
        day,
        SUM(protocol_liquidity_usd) AS tvl_usd
    FROM balancer.liquidity
    WHERE LOWER(pool_type) = 'reclamm'
    GROUP BY 1
),

unique_tokens AS (
    SELECT DISTINCT blockchain, contract_address, decimals
    FROM tokens.erc20
),

daily_volume AS (
    SELECT 
        DATE_TRUNC('day', s.evt_block_time) AS day,
        SUM((s.amountIn / POWER(10, t.decimals)) * p.price) AS volume_usd
    FROM balancer_v3_multichain.vault_evt_swap s
    INNER JOIN reclamm_pools r 
        ON s.pool = r.pool_address 
        AND s.chain = r.blockchain
    LEFT JOIN unique_tokens t 
        ON t.contract_address = s.tokenIn 
        AND t.blockchain = s.chain
    LEFT JOIN prices.usd p 
        ON p.contract_address = s.tokenIn 
        AND p.minute = DATE_TRUNC('minute', s.evt_block_time)
        AND p.blockchain = s.chain
    GROUP BY 1
)

SELECT
    t.day,
    t.tvl_usd AS daily_tvl_usd,
    COALESCE(v.volume_usd, 0) AS daily_volume_usd,
    CASE
        WHEN t.tvl_usd > 0 THEN COALESCE(v.volume_usd, 0) / t.tvl_usd
        ELSE 0
    END AS volume_tvl_ratio
FROM daily_tvl t
LEFT JOIN daily_volume v 
    ON t.day = v.day
ORDER BY 1 DESC
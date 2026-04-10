-- part of a query repo
-- query name: reCLAMM Pools by Chain
-- query link: https://dune.com/queries/6974641

WITH chain_mapping (dune_chain, balancer_ui_chain) AS (
    VALUES 
        ('avalanche_c', 'AVALANCHE'), ('arbitrum', 'ARBITRUM'),
        ('base', 'BASE'), ('gnosis', 'GNOSIS'),
        ('plasma', 'PLASMA'), 
        ('ethereum', 'MAINNET'), ('polygon', 'POLYGON'), ('hyperevm', 'HYPEREVM')
)
SELECT
    '<a href="https://balancer.fi/pools?poolTypes=RECLAMM&networks=' 
    || COALESCE(m.balancer_ui_chain, UPPER(r.chain)) 
    || '">' || r.chain || '</a>' AS "Chain",
    COUNT(DISTINCT contract_address) AS "reCLAMM Pools"
FROM balancer_v3_multichain.reclammpool_evt_virtualbalancesupdated r
LEFT JOIN chain_mapping m ON r.chain = m.dune_chain
GROUP BY r.chain, m.balancer_ui_chain
ORDER BY "reCLAMM Pools" DESC
-- part of a query repo
-- query name: reCLAMM: Protocol Fee Collected
-- query link: https://dune.com/queries/6952926

SELECT SUM(protocol_fee_collected_usd) AS protocol_fee_usd
FROM balancer.protocol_fee
WHERE pool_type = 'reclamm'
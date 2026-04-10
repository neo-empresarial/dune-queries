-- part of a query repo
-- query name: reCLAMM: Daily Protocol Fee
-- query link: https://dune.com/queries/6952924


SELECT SUM(protocol_fee_collected_usd) AS daily_protocol_fee_usd
FROM balancer.protocol_fee
WHERE pool_type = 'reclamm'
AND day = (SELECT MAX(day) FROM balancer.protocol_fee)
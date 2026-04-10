-- part of a query repo
-- query name: reCLAMM Total Pools
-- query link: https://dune.com/queries/6974543

SELECT COUNT(DISTINCT contract_address) AS total_reCLAMM_pools
FROM balancer_v3_multichain.reclammpool_evt_virtualbalancesupdated
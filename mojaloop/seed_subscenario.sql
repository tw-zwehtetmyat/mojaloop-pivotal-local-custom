INSERT INTO central_ledger.transactionSubScenario (name, description)
SELECT candidate.name, candidate.description
FROM (
    SELECT 'PERSON_TO_PERSON' AS name, 'P2P transfer' AS description
    UNION ALL
    SELECT 'PERSON_TO_BUSINESS', 'P2B transfer'
    UNION ALL
    SELECT 'GOVERNMENT_TO_PERSON', 'G2P transfer'
) AS candidate
WHERE NOT EXISTS (
    SELECT 1
    FROM central_ledger.transactionSubScenario AS existing
    WHERE existing.name = candidate.name
);
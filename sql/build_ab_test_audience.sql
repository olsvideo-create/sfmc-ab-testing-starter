/*
  SFMC Query Activity target: AB_Test_Audience
  Recommended data action: Overwrite

  This example uses a deterministic checksum of SubscriberKey so that a
  subscriber keeps the same assignment when the query is rerun.
  Validate supported SQL functions in your own SFMC Business Unit.
*/

SELECT
    src.SubscriberKey,
    src.EmailAddress,
    src.FirstName,
    CASE
        WHEN (ABS(CHECKSUM(src.SubscriberKey)) % 2) = 0 THEN 'A'
        ELSE 'B'
    END AS TestVariant,
    GETDATE() AS AssignedAt
FROM AB_Test_Source AS src
WHERE
    src.ConsentStatus = 'Active'
    AND src.EmailAddress IS NOT NULL
    AND src.EmailAddress <> ''

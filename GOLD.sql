CREATE SCHEMA IF NOT EXISTS "Gold";


DROP VIEW IF EXISTS "Gold".Dim_Card;

CREATE VIEW "Gold".Dim_Card As 

SELECT
*

FROM "Silver".cards_data a

LEFT JOIN "Silver".mcc_codes b
     ON a.id = CAST(b.mcc_code AS INTEGER)

LEFT JOIN  "Silver".transactions_data c
    ON CAST(b.mcc_code AS INTEGER) = c.id




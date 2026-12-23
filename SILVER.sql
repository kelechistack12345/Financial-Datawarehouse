CREATE SCHEMA IF NOT EXISTS "Silver";



DROP TABLE IF EXISTS "Silver".cards_data;

CREATE TABLE "Silver".cards_data (
    id                      INTEGER,
    client_id               INTEGER,
    card_brand              VARCHAR(50),
    card_type               VARCHAR(50),
    card_number             BIGINT,
    expires                 VARCHAR(10),
    cvv                     VARCHAR(4),
    has_chip                VARCHAR(10),
    num_cards_issued        INTEGER,
    credit_limit            VARCHAR(50),
    acct_open_date          VARCHAR(10),
    year_pin_last_changed   INTEGER,
    card_on_dark_web        VARCHAR(10)
);


INSERT INTO "Silver".cards_data (
           id,
    client_id,
    card_brand,
    card_type,
    card_number,
    expires,
    cvv,
    has_chip,
    num_cards_issued,
    credit_limit,
    acct_open_date,
    year_pin_last_changed,
    card_on_dark_web
        )
        SELECT
    id,
    client_id,
    Trim(card_brand),
    card_type,
    card_number,
    expires,
    cvv,
    has_chip,
    num_cards_issued,
    credit_limit,
    acct_open_date,
    year_pin_last_changed,
    card_on_dark_web
    FROM "Bronze".cards_data




DROP TABLE IF EXISTS "Silver".mcc_codes;

CREATE TABLE "Silver".mcc_codes (
    mcc_code VARCHAR(4) PRIMARY KEY,
    mcc_description VARCHAR(150),
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO "Silver".mcc_codes (
    mcc_code,
    mcc_description
)
SELECT
    key AS mcc_code,
    value #>> '{}' AS mcc_description
FROM "Bronze".mcc_codes,
LATERAL jsonb_each(json_data);




DROP TABLE IF EXISTS "Silver".transactions_data ;

CREATE TABLE "Silver".transactions_data  (
    id              BIGINT PRIMARY KEY,
    date            TIMESTAMP,
    client_id       INTEGER,
    card_id         INTEGER,
    amount          VARCHAR(50),
    use_chip        VARCHAR(50),
    merchant_id     INTEGER,
    merchant_city   VARCHAR(100),
    merchant_state  VARCHAR(50),
    zip             VARCHAR(10),
    mcc             VARCHAR(10),
    errors          VARCHAR(255)
);

INSERT INTO "Silver".transactions_data (
  id,
    date,
    client_id,
    card_id,
    amount,
    use_chip,
    merchant_id,
    merchant_city,
    merchant_state,
    zip,
    mcc,
    errors 
        )
        SELECT
            *
            FROM "Bronze".transactions_data



DROP TABLE IF EXISTS "Silver".users_data;

CREATE TABLE "Silver".users_data (
    id                  INTEGER PRIMARY KEY,
    current_age         INTEGER,
    retirement_age      INTEGER,
    birth_year          INTEGER,
    birth_month         INTEGER,
    gender              VARCHAR(20),
    address             VARCHAR(150),
    latitude            NUMERIC(10,6),
    longitude           NUMERIC(10,6),
    per_capita_income   VARCHAR(50),
    yearly_income       VARCHAR(50),
    total_debt          VARCHAR(50),
    credit_score        INTEGER,
    num_credit_cards    INTEGER
);


INSERT INTO "Silver".users_data (
      id,
    current_age,
    retirement_age,
    birth_year,
    birth_month,
    gender,
    address,
    latitude,
    longitude,
    per_capita_income,
    yearly_income,
    total_debt,
    credit_score,
    num_credit_cards
        )
        SELECT
            *
            FROM "Bronze".users_data 




CREATE TABLE "Silver".train_fraud_labels (
    transaction_id BIGINT PRIMARY KEY,
    target VARCHAR(10),
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO "Silver".train_fraud_labels
    (transaction_id, target)

SELECT
    key::BIGINT AS transaction_id,
    value AS target
FROM "Bronze".Download_Part_1,
LATERAL jsonb_each_text(json_data -> 'target')

UNION ALL

SELECT
    key::BIGINT,
    value
FROM "Bronze".Download_Part_2,
LATERAL jsonb_each_text(json_data -> 'target')

UNION ALL

SELECT
    key::BIGINT,
    value
FROM "Bronze".Download_Part_3,
LATERAL jsonb_each_text(json_data -> 'target')

UNION ALL

SELECT
    key::BIGINT,
    value
FROM "Bronze".Download_Part_4,
LATERAL jsonb_each_text(json_data -> 'target');


SELECT
    key::BIGINT,
    value
FROM "Bronze".Download_Part_5,
LATERAL jsonb_each_text(json_data -> 'target');
			
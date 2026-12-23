-- Database: Financial Transactions Data

-- DROP DATABASE IF EXISTS "Financial Transactions Data";

CREATE DATABASE "Financial Transactions Data"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'English_United States.1252'
    LC_CTYPE = 'English_United States.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;


CREATE SCHEMA "Bronze"	

CREATE OR REPLACE PROCEDURE "Bronze".Load_Bronze()
LANGUAGE plpgsql
AS $$
BEGIN

DROP TABLE IF EXISTS "Bronze".cards_data;

CREATE TABLE "Bronze".cards_data (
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


COPY "Bronze".cards_data
FROM 'C:\Financial Transactions Dataset\Data source\cards_data.csv'
WITH (FORMAT CSV, HEADER TRUE);


DROP TABLE IF EXISTS "Bronze".mcc_codes;

CREATE TABLE "Bronze".mcc_codes (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".mcc_codes (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\mcc_codes.json'
)::JSONB;






DROP TABLE IF EXISTS "Bronze".Download_Part_1;

CREATE TABLE "Bronze".Download_Part_1 (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".Download_Part_1 (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\Spilt_Json_File_Copilot\Download_Part_1.json'
)::JSONB;


DROP TABLE IF EXISTS "Bronze".Download_Part_2;

CREATE TABLE "Bronze".Download_Part_2 (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".Download_Part_2 (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\Spilt_Json_File_Copilot\Download_Part_2.json'
)::JSONB;


DROP TABLE IF EXISTS "Bronze".Download_Part_3;

CREATE TABLE "Bronze".Download_Part_3 (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".Download_Part_3 (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\Spilt_Json_File_Copilot\Download_Part_3.json'
)::JSONB;



DROP TABLE IF EXISTS "Bronze".Download_Part_4;

CREATE TABLE "Bronze".Download_Part_4 (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".Download_Part_4 (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\Spilt_Json_File_Copilot\Download_Part_4.json'
)::JSONB;


DROP TABLE IF EXISTS "Bronze".Download_Part_5;

CREATE TABLE "Bronze".Download_Part_5 (
    json_data JSONB,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO "Bronze".Download_Part_5 (json_data)
SELECT pg_read_file(
    'C:\Financial Transactions Dataset\Data source\Spilt_Json_File_Copilot\Download_Part_5.json'
)::JSONB;




DROP TABLE IF EXISTS "Bronze".transactions_data;

CREATE TABLE "Bronze".transactions_data (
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


COPY "Bronze".transactions_data
FROM 'C:\Financial Transactions Dataset\Data source\transactions_data.csv'
WITH (FORMAT CSV, HEADER TRUE);


DROP TABLE IF EXISTS "Bronze".users_data;

CREATE TABLE "Bronze".users_data (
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


COPY "Bronze".users_data
FROM 'C:\Financial Transactions Dataset\Data source\users_data.csv'
WITH (FORMAT CSV, HEADER TRUE);

END;
$$;


-- EXECUTE STORED PROCEDURE
CALL "Bronze".Load_Bronze();
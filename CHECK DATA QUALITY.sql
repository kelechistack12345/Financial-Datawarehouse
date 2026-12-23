SELECT * FROM "Silver".users_data

select view 

SELECT * FROM "Gold".dim_card

SELECT
*
FROM gold.;

SELECT * FROM "Silver".train_fraud_labels order by transaction_id desc 


SELECT * FROM "Bronze".Download_Part_1
LIMIT 10


SELECT
    key AS mcc_code,
    value #>> '{}' AS mcc_description
FROM "Bronze".mcc_codes,
LATERAL jsonb_each(json_data);


SELECT * FROM "Bronze".train_fraud_labels

SELECT version();

SHOW work_mem;
SHOW maintenance_work_mem;
SHOW shared_buffers;
SHOW max_connections;

SELECT length(
    pg_read_file(
        'C:/Financial Transactions Dataset/Data source/train_fraud_labels.json'
    )
) AS file_characters;


INSERT INTO "Bronze".train_fraud_labels (json_data)
SELECT
    pg_read_file(
        'C:/Financial Transactions Dataset/Data source/train_fraud_labels.json'
    )::JSONB;


SELECT
    pg_size_pretty(
        (pg_stat_file(
            'C:/Financial Transactions Dataset/Data source/train_fraud_labels.json'
        )).size
    ) AS actual_file_size;


SELECT
    jsonb_typeof(
        pg_read_file(
            'C:/Financial Transactions Dataset/Data source/train_fraud_labels.json'
        )::JSONB
    );

SELECT
    jsonb_object_length(
        (pg_read_file(
            'C:/Financial Transactions Dataset/Data source/train_fraud_labels.json'
        )::JSONB)->'target'
    ) AS total_records;


  SELECT
            count(*) 
            FROM "Silver".mcc_codes   


    SELECT
            *
            FROM "Silver".users_data order by id asc

	 SELECT
            *
            FROM "Silver".mcc_codes	order by mcc_code asc


		 SELECT
            *
            FROM "Silver".transactions_data order by card_id desc
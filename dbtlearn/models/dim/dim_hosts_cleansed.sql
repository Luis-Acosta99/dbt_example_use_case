{{
  config(
    materialized = 'view'
    )
}}

WITH dim_hosts_cleansed AS(
SELECT * FROM {{ref("src_hosts")}}
)

SELECT
    host_id, 
    NVL(host_name, 'Anonymous') AS host_name, 
    IS_SUPERHOST, 
    CREATED_AT, 
    UPDATED_AT
FROM
    dim_hosts_cleansed
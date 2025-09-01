WITH fct_reviews_lcleansed AS (
SELECT * 
FROM 
    {{ref('fct_reviews')}}
    frev
JOIN 
    {{ref('dim_listings_cleansed')}}
    dlc
ON frev.LISTING_ID = dlc.LISTING_ID
)

SELECT
    *
FROM
    fct_reviews_lcleansed
WHERE
    review_date < created_at
-- Staging table for raw Parquet ingestion
CREATE TABLE public.customer_reviews (
    marketplace VARCHAR(10),
    customer_id VARCHAR(50),
    review_id VARCHAR(50),
    product_id VARCHAR(50),
    product_parent VARCHAR(50),
    product_title VARCHAR(500),
    product_category VARCHAR(100),
    star_rating INT,
    helpful_votes INT,
    total_votes INT,
    vine VARCHAR(5),
    verified_purchase VARCHAR(5),
    review_headline VARCHAR(500),
    review_body VARCHAR(65000),
    review_date VARCHAR(50)
);

-- Production analytics table with optimized data types
CREATE TABLE public.production_reviews (
    marketplace VARCHAR(10),
    customer_id VARCHAR(50),
    review_id VARCHAR(50),
    product_id VARCHAR(50),
    product_parent VARCHAR(50),
    product_title VARCHAR(500),
    product_category VARCHAR(100),
    star_rating INT,
    helpful_votes INT,
    total_votes INT,
    vine VARCHAR(5),
    verified_purchase VARCHAR(5),
    review_headline VARCHAR(500),
    review_body VARCHAR(65000),
    review_date DATE
);
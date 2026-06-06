-- Bulk copy from processed S3 Parquet data lake layer into staging text table
COPY public.customer_reviews 
FROM 's3://cloud-de-reviews-project-bes/processed/' 
IAM_ROLE 'arn:aws:iam::490004629664:role/Redshift-S3-Ingest-Role' 
FORMAT AS PARQUET;

-- Staging-to-production migration with high-performance date type casting
INSERT INTO public.production_reviews 
SELECT 
    marketplace, customer_id, review_id, product_id, product_parent, 
    product_title, product_category, star_rating, helpful_votes, total_votes, 
    vine, verified_purchase, review_headline, review_body, 
    TO_DATE(review_date, 'YYYY-MM-DD') AS review_date 
FROM public.customer_reviews;
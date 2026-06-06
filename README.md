# Serverless Big Data Pipeline: AWS Step Functions Orchestration

An end-to-end cloud data engineering architecture automating data ingestion, schema enforcement, and transformation workflows using an AWS modern data stack.

## System Architecture
- **Storage & Data Lake Layer:** Amazon S3 (Raw landing zone and optimized Parquet target layers)
- **Cataloging & Metadata:** AWS Glue Crawler and AWS Glue Data Catalog
- **Compute / ETL Engine:** Serverless Apache Spark (AWS Glue Visual ETL)
- **Data Warehouse:** Amazon Redshift Serverless (Staging-to-Production dual-layer data architecture)
- **Orchestration / Workflow:** AWS Step Functions (Standard Workflow executing task-polling pattern)

## Key Technical Problem-Solving
- **Decoupled Asynchronous Database Execution:** Leveraged the serverless **Redshift Data API** within AWS Step Functions instead of a persistent JDBC/ODBC pool connection, optimizing operational costs.
- **Granular IAM Authorization Resolution:** Configured precise, least-privilege IAM policies, intentionally overcoming security authorization hurdles including `redshift-serverless:GetCredentials` and `redshift-data:ExecuteStatement`.
- **Schema Optimization:** Implemented automated PySpark type casting to convert dirty semi-structured text files into analytical schemas prior to warehouse insertion.

##  Deployment / Execution Guide
1. Run the data definition scripts located in `/sql/staging_schema.sql` inside your Amazon Redshift Query Editor.
2. Deploy the AWS Step Function workflow by importing the JSON blueprint found in `/step_functions/state_machine.json`.
3. Assure the Step Functions execution role contains `AmazonRedshiftDataFullAccess` and an inline policy allowing `redshift-serverless:GetCredentials`.
4. Click **Start Execution** inside Step Functions to watch the visual pipeline run natively on autopilot.
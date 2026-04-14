# YouTube Trending Data Pipeline

This project is an end-to-end data pipeline built on AWS to collect, process, and analyze YouTube trending video data across multiple regions.

It follows a medallion architecture (Bronze → Silver → Gold), where raw data is ingested, cleaned, validated, and transformed into analytics-ready datasets.

The pipeline is automated using AWS Step Functions and includes data quality checks, failure alerts, and scheduled execution.

---

## Overview

The goal of this project is to automate the process of collecting and analyzing YouTube trending data.

Instead of manually downloading datasets, the pipeline fetches data using the YouTube API, processes it through different layers, and generates useful analytics.

The pipeline produces:

* Trending metrics (views, likes, engagement)
* Channel-level performance insights
* Category-level analysis

It supports multiple regions and can run on a schedule using EventBridge.

---

## Architecture

The pipeline follows a Medallion Architecture:

Data Sources → Bronze → Silver → Data Quality → Gold → Analytics

* Bronze: Raw JSON/CSV data stored in S3
* Silver: Cleaned and structured data (Parquet)
* Gold: Aggregated analytics tables

Orchestration is handled using AWS Step Functions.

---

## Tech Stack

* AWS Lambda
* AWS Glue (PySpark)
* Amazon S3
* AWS Step Functions
* Amazon EventBridge
* AWS Glue Data Catalog
* Amazon Athena
* Amazon SNS
* Amazon CloudWatch
* Python, PySpark, SQL

---

## Project Structure

```
youtube-data-pipeline/
│
├── lambdas/
│   ├── youtube_api_integration/
│   └── json_to_parquet/
│
├── glue_jobs/
│   ├── bronze_to_silver_statistics.py
│   └── silver_to_gold_analytics.py
│
├── data_quality/
│   └── dq_lambda.py
│
├── step_functions/
│   └── pipeline_orchestration.json
│
├── scripts/
│   ├── upload_to_s3.sh
│   └── information.md
│
├── data/
│   ├── {region}videos.csv
│   └── {region}_category_id.json
│
└── architecture.png
```

---

## Data Flow

### Bronze Layer (Raw Data)

* Data is collected using YouTube Data API
* Stored in S3 as raw JSON
* Partitioned by region and date

Historical CSV data can also be uploaded using the script.

---

### Silver Layer (Cleansed Data)

* Data is cleaned and transformed using AWS Glue
* Schema is enforced and null values handled
* Data is stored in Parquet format

Reference data is also converted from JSON to Parquet.

---

### Data Quality Gate

Before moving to Gold layer, data is validated:

* Minimum row count check
* Null value threshold
* Schema validation
* Data freshness

If validation fails, pipeline stops and sends an alert.

---

### Gold Layer (Analytics)

Final aggregated tables are created:

* Trending analytics
* Channel analytics
* Category analytics

These tables are query-ready using Athena.

---

## Gold Layer Output Tables

### trending_analytics

* Total videos
* Total views
* Average engagement
* Region-wise metrics

---

### channel_analytics

* Channel performance
* Ranking by region
* Engagement metrics

---

### category_analytics

* Category-wise video distribution
* View share percentage
* Engagement trends

---

## Prerequisites

* AWS account
* YouTube Data API key
* AWS CLI configured
* Python 3.9+

---

## AWS Setup (Basic)

Create S3 buckets:

```bash
aws s3 mb s3://<bronze-bucket>
aws s3 mb s3://<silver-bucket>
aws s3 mb s3://<gold-bucket>
```

Create Glue databases:

```bash
aws glue create-database --database-input '{"Name": "<bronze_db>"}'
aws glue create-database --database-input '{"Name": "<silver_db>"}'
aws glue create-database --database-input '{"Name": "<gold_db>"}'
```

Create SNS topic:

```bash
aws sns create-topic --name <sns-topic>
```

---

## Running the Pipeline

### Manual Run

```bash
aws stepfunctions start-execution \
  --state-machine-arn <state-machine-arn>
```

### Scheduled Run

Use EventBridge:

```bash
rate(6 hours)
```

---

## Monitoring

* Step Functions → execution flow
* CloudWatch → logs
* SNS → alerts
* Athena → query results

---

## Supported Regions

US, GB, CA, DE, FR, IN, JP, KR, MX, RU

---

## Data Sources

* YouTube Data API v3
* Kaggle YouTube dataset

---

## About This Project

This project was built to understand how real-world data pipelines are designed using AWS.

It covers:

* API-based data ingestion
* ETL pipelines using Glue
* Workflow orchestration
* Data quality validation
* Building analytics datasets

The focus was on building something close to a real production pipeline rather than a simple demo.

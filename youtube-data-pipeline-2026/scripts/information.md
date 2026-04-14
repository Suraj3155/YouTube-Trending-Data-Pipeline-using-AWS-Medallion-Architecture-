# Project Configuration

## S3 Buckets
- Bronze Bucket: <bronze-bucket>
- Silver Bucket: <silver-bucket>
- Gold Bucket: <gold-bucket>
- Script Bucket: <script-bucket>

## Glue Databases
- Bronze: <bronze_database>
- Silver: <silver_database>
- Gold: <gold_database>

## Glue Job Parameters

### Bronze to Silver
--bronze_database <bronze_database>  
--bronze_table <bronze_table>  
--silver_bucket <silver_bucket>  
--silver_database <silver_database>  
--silver_table <silver_table>  

### Silver to Gold
--silver_database <silver_database>  
--gold_bucket <gold_bucket>  
--gold_database <gold_database>  

## SNS Alerts
- Topic ARN: <sns-topic-arn>
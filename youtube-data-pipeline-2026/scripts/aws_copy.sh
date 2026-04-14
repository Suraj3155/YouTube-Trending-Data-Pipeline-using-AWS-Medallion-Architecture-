
# Upload YouTube dataset files to S3 (Bronze layer)
# NOTE: Update the bucket name before running

BUCKET_NAME="<your-bucket-name>"
BASE_PATH="youtube/raw_statistics"


# Canada
aws s3 cp CAvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=ca/
aws s3 cp CA_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=ca/

# Germany
aws s3 cp DEvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=de/
aws s3 cp DE_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=de/

# France
aws s3 cp FRvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=fr/
aws s3 cp FR_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=fr/

# UK
aws s3 cp GBvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=gb/
aws s3 cp GB_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=gb/

# India
aws s3 cp INvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=in/
aws s3 cp IN_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=in/

# Japan
aws s3 cp JPvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=jp/
aws s3 cp JP_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=jp/

# Korea
aws s3 cp KRvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=kr/
aws s3 cp KR_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=kr/

# Mexico
aws s3 cp MXvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=mx/
aws s3 cp MX_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=mx/

# Russia
aws s3 cp RUvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=ru/
aws s3 cp RU_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=ru/

# US
aws s3 cp USvideos.csv s3://$BUCKET_NAME/$BASE_PATH/region=us/
aws s3 cp US_category_id.json s3://$BUCKET_NAME/$BASE_PATH/region=us/
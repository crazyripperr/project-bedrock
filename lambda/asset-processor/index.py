import json
import urllib.parse

def lambda_handler(event, context):
    """
    Processes S3 upload events.
    Logs filename to CloudWatch (EXAM REQUIREMENT).
    """
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = urllib.parse.unquote_plus(event['Records'][0]['s3']['object']['key'])
    size = event['Records'][0]['s3']['object']['size']
    
    # REQUIRED log format
    print(f"Image received: {key}")
    print(f"Bucket: {bucket}")
    print(f"Size: {size} bytes")
    
    return {
        'statusCode': 200,
        'body': json.dumps('File processed successfully!')
    }

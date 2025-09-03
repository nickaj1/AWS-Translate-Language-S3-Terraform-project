import json
import boto3
import os

def lambda_handler(event, context):
    s3 = boto3.client('s3')
    translate = boto3.client('translate')
    request_bucket = os.environ['REQUEST_BUCKET']
    response_bucket = os.environ['RESPONSE_BUCKET']

    # Get the uploaded file info from the event
    key = event['Records'][0]['s3']['object']['key']
    response = s3.get_object(Bucket=request_bucket, Key=key)
    input_data = json.loads(response['Body'].read())

    source_lang = input_data.get('source_language', 'en')
    target_lang = input_data.get('target_language', 'de')
    texts = input_data.get('texts', [])

    translated_texts = []
    for text in texts:
        result = translate.translate_text(
            Text=text,
            SourceLanguageCode=source_lang,
            TargetLanguageCode=target_lang
        )
        translated_texts.append(result['TranslatedText'])

    output_data = {
        'source_language': source_lang,
        'target_language': target_lang,
        'original_texts': texts,
        'translated_texts': translated_texts
    }

    output_key = key.replace('.json', '_translated.json')
    s3.put_object(
        Bucket=response_bucket,
        Key=output_key,
        Body=json.dumps(output_data).encode('utf-8')
    )
    return {'status': 'success', 'output_key': output_key}

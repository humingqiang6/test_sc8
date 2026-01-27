def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The runtime information of the Lambda function
    
    Returns:
        dict: A dictionary containing the response with status code and body
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }
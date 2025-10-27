import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The context object containing runtime information
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response


# Example usage for testing locally
if __name__ == "__main__":
    # Simulate a Lambda event and context
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test',
        'aws_request_id': 'test-request-id'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(result)

output "UserTable" {	
   value = aws_dynamodb_table.user_table.id
}

output "userfunctions_lambda" {
  # Nom de la fonction Lambda
  value = aws_lambda_function.userfunctions_lambda.function_name 
}
output "APIEndpoint" {
  value = aws_api_gateway_stage.rest_api.invoke_url
}

# Output for Cognito User Pool
output "UserPool" {
  value = aws_cognito_user_pool.user_pool.id
}

output "UserPoolClient" {
  value = aws_cognito_user_pool_client.user_pool_client.id
}

output "UserPoolAdminGroupName" {
  value = var.user_pool_admin_group_name
}

output "CognitoLoginURL" {
  value = "https://${aws_cognito_user_pool_client.user_pool_client.id}.auth.${var.region}.amazoncognito.com/login?client_id=${aws_cognito_user_pool_client.user_pool_client.id}&response_type=code&redirect_uri=http://localhost"
}

output "CognitoAuthCommand" {
  value = "aws cognito-idp initiate-auth --auth-flow USER_PASSWORD_AUTH --client-id ${aws_cognito_user_pool_client.user_pool_client.id} --region ${var.region} --auth-parameters USERNAME=<user@example.com>,PASSWORD=<password>"
}
output "function_name" {
  description = "Lambda Function Name"
  value       = aws_lambda_function.main.function_name
}

output "api_gateway_url" {
  description = "API Gateway URL"
  value       = "${aws_apigatewayv2_stage.default.invoke_url}/hello"
}

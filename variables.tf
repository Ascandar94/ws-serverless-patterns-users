variable "region" {default="eu-north-1"}
variable "workshop_stack_base_name" {
    default = "ws-serverless-patterns"
}

variable "lambda_runtime" {
    default = "python3.11"
}

variable "lambda_timeout" {
    default = 30
}

variable "lambda_tracing_config" {
    default = "Active"
}
variable "user_pool_admin_group_name" {
    default = "APIAdministrators"
}

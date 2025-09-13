
# creation de l'archive zip pour la fonction Lambda
data "archive_file" "userfunctions_lambda_zip" { 
  source_dir = "src/users/"
  output_path = "/tmp/userfunctions_lambda.zip"
  type        = "zip"
  depends_on  = [null_resource.build_dependencies] # dépendances de construction
}

# pour installer les dépendances Python
resource "null_resource" "build_dependencies" { 
  provisioner "local-exec" {
    command = "python3 -m pip install -r src/users/requirements.txt -t src/users/python"
    }

  # pour s'assurer que les dépendances sont construites avant de créer la fonction Lambda
  triggers = {
    dependencies = filemd5("src/users/requirements.txt")
    source = filemd5("src/users/lambda_function.py")
  }
}

resource "aws_lambda_function" "userfunctions_lambda" {
  filename      = "${data.archive_file.userfunctions_lambda_zip.output_path}"
  function_name = "${var.workshop_stack_base_name}_userfunctions_lambda"
  description   = "Handler for all users related operations"
  role          = "${aws_iam_role.userfunctions_lambda_role.arn}"
  handler       = "lambda_function.lambda_handler"
  source_code_hash = "${data.archive_file.userfunctions_lambda_zip.output_base64sha256}"
  runtime = var.lambda_runtime
  timeout = var.lambda_timeout
  # trace configuration pour AWS X-Ray
  tracing_config {
    mode = var.lambda_tracing_config
  }

  environment {
    variables = {
      USERS_TABLE = aws_dynamodb_table.user_table.id
    }
  }
}


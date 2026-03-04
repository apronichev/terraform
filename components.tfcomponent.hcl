component "s3_bucket" {
  source = "./modules/simple-s3-bucket"

  inputs = {
    bucket_name = "${var.steven_stack_name}-${var.environment}-bucket"
    tags = {
      Environment = var.environment
      Stack       = var.steven_stack_name
    }
  }

  providers = {
    aws = provider.aws.this
  }
}

component "iam_role" {
  source = "./modules/simple-iam-role"

  inputs = {
    role_name = "${var.steven_stack_name}-${var.environment}-role"
  }

  providers = {
    aws = provider.aws.this
  }
}

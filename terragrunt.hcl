# Root config: S3 backend for all stacks. Set TG_STATE_BUCKET (and optionally TG_LOCK_TABLE, AWS_REGION).
remote_state {
  backend = "s3"

  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }

  config = {
    bucket         = get_env("TG_STATE_BUCKET", "REPLACE-WITH-YOUR-STATE-BUCKET")
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = get_env("AWS_REGION", "us-east-1")
    encrypt        = true
    dynamodb_table = get_env("TG_LOCK_TABLE", "terraform-locks")
  }
}

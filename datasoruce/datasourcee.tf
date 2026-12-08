data "terraform_remote_state" "remote-state" {
  backend = "s3"

  config = {
    bucket = "terraform-soberyl"
    key = "remote-state"
    region ="ap-northeast-2"
  }
}

output "vpc_id" {
  value = data.terraform_remote_state.remote-state.outputs.vpc_id
}
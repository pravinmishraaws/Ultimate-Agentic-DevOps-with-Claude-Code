# Remote state backend (S3 + DynamoDB locking).
#
# The backend is commented out on the first run because the state bucket
# does not exist yet. Bootstrap order:
#
#   1. Run `terraform init` with this block commented out (local state).
#   2. Run `terraform apply` to create the resources, including any state
#      bucket / lock table you define for this purpose.
#   3. Uncomment the block below, set the bucket and table names, then run:
#        terraform init -migrate-state
#
# The state bucket and DynamoDB lock table must already exist before step 3.
# Do not commit terraform.tfstate files to git.

# terraform {
#   backend "s3" {
#     bucket         = "joaoportfolio-site-terraform-state"   # replace with your state bucket
#     key            = "joaoportfolio-site/terraform.tfstate"
#     region         = "eu-west-1"
#     dynamodb_table = "joaoportfolio-site-terraform-locks"   # replace with your lock table
#     encrypt        = true
#   }
# }

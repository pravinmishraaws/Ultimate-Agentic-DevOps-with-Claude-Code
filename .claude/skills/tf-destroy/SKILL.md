---
name: tf-destroy
description: Safely destroy all Terraform-managed infrastructure
allowed-tools: Bash, Read
disable-model-invocation: true
---

**DESTRUCTIVE ACTION**: this removes all AWS infrastructure managed by this project. It cannot be undone.

1. Run `cd terraform && terraform plan -destroy -no-color -out=teardown.tfplan`
2. List every resource that will be removed
3. Read `terraform/main.tf`. If the S3 bucket does not have `force_destroy = true`, stop here. Explain that AWS will not delete a bucket that still has files in it. Ask the user to add that line to the bucket, run `/tf-apply`, and then run `/tf-destroy` again
4. Ask the user to type `destroy` to confirm. If the answer is anything else, stop
5. Run `cd terraform && terraform apply -no-color teardown.tfplan`

After it completes:
- [ ] Run `cd terraform && terraform state list` and confirm that nothing is left
- [ ] Remind the user to check the AWS Billing console the next day

If it fails, do NOT retry automatically. Show the error, list what still exists, and wait for instructions.

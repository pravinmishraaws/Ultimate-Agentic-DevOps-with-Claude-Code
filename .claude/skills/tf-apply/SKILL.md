---
name: tf-apply
description: Run terraform apply to create or update AWS infrastructure. Use after reviewing a terraform plan.
allowed-tools: Bash, Read
disable-model-invocation: true
---

Apply the Terraform changes only after the user has seen them and said yes.

1. Run `cd terraform && terraform plan -no-color -out=apply.tfplan`
2. Summarize how many resources will be added, changed, or destroyed. Name every resource that will be destroyed or replaced
3. If there are no changes, say so and stop
4. Ask "Apply this plan?" and wait for an explicit yes. If the answer is anything else, stop
5. Run `cd terraform && terraform apply -no-color apply.tfplan`

Applying the saved plan file means Terraform does exactly what the user reviewed, and nothing else.

After apply completes:
- [ ] Show the key outputs (CloudFront URL, S3 bucket name, distribution ID)
- [ ] Verify the deployment by checking if the CloudFront distribution status is "Deployed"
- [ ] Report any errors and suggest fixes

If apply fails, do NOT retry automatically. Show the error and wait for instructions.

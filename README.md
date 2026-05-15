# terraform-multi-account
A PoC for using Terraform with multiple AWS accounts

## Example Usage
This example will create an SSM parameter in the "dev-1" environment. In practical usage, "dev-1" would be determined externally and handled as an environment variable or passed to a script as a parameter.

### Requirement
* Credentials for an AWS account that can assume the role whose role_arn is in var/dev-1.backend
* An S3 bucket, which needs to be specified in var/dev-1.backend and var/dev-1.tfvars
* Valid AWS credentials in the current session, e.g. by exporting an AWS_PROFILE that corresponds to one in ~/.aws/credentials

### Init, Plan, and Apply
`export AWS_PROFILE=my_profile` \
`app_env='dev-1'; terraform init -backend-config="var/${app_env}.backend"` \
`app_env='dev-1'; terraform plan -var-file="var/${app_env}.tfvars"` \
`app_env='dev-1'; terraform apply -var-file="var/${app_env}.tfvars"`

# Jenkins AWS SSO Setup

The Jenkins pipeline uses the AWS CLI SSO profile `jenkins-sso` to authenticate
with AWS and run Terraform.

## Configure the Jenkins agent

Run the following commands as the Jenkins service user on the actual Jenkins
agent where the job runs:

```bash
aws configure sso --profile jenkins-sso
aws sso login --profile jenkins-sso
```

The Jenkins agent must have both the AWS CLI and Terraform installed.

The SSO session must still be valid when Jenkins runs. If the profile is
configured on your personal machine instead of the Jenkins agent, Jenkins
will not see it.

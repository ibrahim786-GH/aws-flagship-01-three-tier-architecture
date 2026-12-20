# Infrastructure as Code - AWS CloudFormation

## Flagship Project 01

This directory contains a reusable AWS CloudFormation
reference template representing the baseline architecture
implemented during this project.

## Template Coverage

- Amazon VPC and subnet architecture
- Internet Gateway and NAT Gateway
- Route tables and network routing
- Security groups
- IAM roles and instance profiles
- Amazon RDS MySQL Multi-AZ
- Application Load Balancers and target groups
- EC2 launch templates
- Auto Scaling Groups

## Template File

[CloudFormation Baseline Template](baseline-template.json)

## Validation

The template was successfully validated using the
AWS CLI through AWS CloudShell.

Command:

aws cloudformation validate-template --template-body file://baseline-template.json --region us-east-1

Validation status: PASSED

## Implementation Approach

The infrastructure was initially deployed manually
through the AWS Management Console to demonstrate
hands-on architectural and operational competency.

The CloudFormation template provides a foundation
for repeatable infrastructure provisioning.

## Scope and Limitations

- Template validation was completed successfully.
- A separate CloudFormation stack was not deployed.
- Runtime deployment validation remains outstanding.
- WAF, custom monitoring alarms and HTTPS configuration
  are outside the baseline template scope.
- Duplicate infrastructure deployment was avoided
  to minimize unnecessary AWS charges.

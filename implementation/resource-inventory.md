# AWS Resource Inventory

|AWS Service|Resource Name|Configuration|Status|
|-|-|-|-|
|VPC|p1-vpc|10.20.0.0/16, us-east-1|Created|
|Subnets|8 project subnets|four per AZ across us-east-1a \& us-east-1b|Created|
|Internet Gateway|p1-igw|Attached to p1-vpc|Created|
|NAT Gateway|p1-nat-a|Public, Zonal, p1-public-a|Created|
|Route Tables|3 custom route tables|Public, Private, Isolated DB|Configured\*|
|Elastic IP|NAT Gateway EIP|Associated with p1-nat-a|Allocated|
|Security Groups|5 project security groups|Tier-specific inbound rules, SG references, restricted public access|Configured|
|EC2 Launch Template|p1-app-lt|AL2023 x86\_64, t3.micro, encrypted gp3 8 GiB, p1-app-sg, p1-app-role, IMDSv2, Standard CPU credits, automated application bootstrap|Configured|
|EC2 Launch Template|p1-web-lt|AL2023 x86\_64, t3.micro, encrypted gp3 8 GiB, p1-web-sg, p1-web-role, IMDSv2, Standard CPU credits, automated NGINX bootstrap|Configured|
|Auto Scaling Groups|||Pending|
|Dynamic Scaling Policy|p1-web-requests|Target tracking, ALB request count per target 30, 180s warmup, scale-in enabled|Enabled|
|Application Load Balancers|p1-internal-alb|Internal, two private application subnets, HTTP:80, p1-app-tg|Active|
|Application Load Balancers|p1-public-alb|Internet-facing, two public subnets, HTTP:80, p1-web-tg|Active|
|Target Group|p1-app-tg|HTTP:8080, Instance targets, /health, 30-second deregistration delay|Configured|
|Target Group|p1-web-tg|HTTP:80, Instance targets, /health, 30-second deregistration delay|Configured|
|Amazon RDS|p1-mysql|MySQL 8.4.13, db.t3.micro, Multi-AZ, gp3 20 GiB, encrypted, private access, 1-day backup retention|Available|
|DB Subnet Group|p1-db-subnets|Two isolated DB subnets across two AZs|Created|
|AWS Secrets Manager|RDS-managed master secret|Secure DB credential management|Active|
|IAM Role|p1-web-role|EC2 trust, instance profile, SSM access, no database secret access|Validated|
|IAM Role|p1-app-role|EC2 trust, instance profile, SSM access, scoped database secret access|Validated|
|IAM Inline Policy|p1-read-db-secret|GetSecretValue restricted to the specific RDS master secret ARN|Validated|
|CloudWatch Alarms|TargetTracking-p1-web-asg|Two AWS-managed alarms for automatic scale-out and scale-in|Active|
|CloudWatch Alarm|p1-target-5xx|Target 5XX errors >= 1, 60s period, missing data not breaching|Configured|
|Amazon CloudWatch|Infrastructure metrics|ALB, ASG, EC2 and RDS monitoring|Validated|
|AWS WAF Web ACL|p1-web-acl|Regional, associated with public ALB, default Allow|Active|
|WAF Custom Rule|p1-test-block|Exact URI path /blocked-demo, Block|Validated - HTTP 403|
|WAF Rate-Based Rule|p1-rate-limit|3000 requests per source IP per 5 minutes, Block|Configured - Enforcement not tested|
|ACM and Route 53|HTTPS and custom DNS|Deferred due to absence of owned domain|Not Deployed|
|Public ALB Listener|HTTP:80|Restricted tester access and successful application connectivity|Validated|
|AWS Systems Manager|Fleet Manager and Session Manager|Four managed nodes online, private administrative access|Validated|
|AWS CloudTrail|Event History|Infrastructure management event auditing|Validated|
|AWS CloudFormation|baseline-template.json|Three-tier IaC reference template|Validated - Not Deployed|




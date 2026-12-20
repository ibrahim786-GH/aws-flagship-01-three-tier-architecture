# Security Architecture and Guardrails

## Flagship Project 01

The architecture implements a defence-in-depth approach
using multiple AWS security controls.

## 1. Network Security

- Dedicated VPC with eight subnets across two Availability Zones.
- Private web, application and database tiers.
- Public Application Load Balancer with IP-restricted ingress.
- Security group references between application tiers.
- No public IP addresses assigned to EC2 instances.
- RDS public access disabled.
- No inbound SSH or RDP access.
- Isolated database subnets without internet routing.

## 2. Identity and Access Management

- Administrative access protected by MFA.
- Separate IAM roles for web and application instances.
- Scoped Secrets Manager permissions for the application role.
- Web role denied database secret access.
- IMDSv2 enforced on EC2 instances.
- IAM Policy Simulator used to validate permissions.

## 3. Data Protection

- Encrypted EBS volumes.
- Encrypted RDS storage.
- AWS Secrets Manager for database credentials.
- TLS-encrypted application-to-database connectivity.
- Encrypted automated database backups.

## 4. Application Layer Security

AWS WAF is associated with the public Application Load
Balancer using two custom rules:

| Rule | Configuration | Validation |
|---|---|---|
| URI blocking | Exact match /blocked-demo | PASS - HTTP 403 |
| Rate limiting | 3000 requests per source IP per 5 minutes | Configured, not tested |

## 5. Secure Administration and Auditing

- AWS Systems Manager Session Manager.
- Private EC2 administrative connectivity without SSH.
- CloudWatch infrastructure monitoring.
- CloudTrail management event auditing.
- Application error alarm for HTTP 5XX responses.

## 6. Security Validation

| Control | Result |
|---|---|
| Private EC2 networking | PASS |
| Restricted ALB ingress configuration | PASS |
| RDS public access disabled | PASS |
| IAM web role secret access | Denied in simulation |
| IAM application role secret access | Allowed in simulation |
| Database TLS | PASS |
| WAF URI blocking | PASS |
| Session Manager connectivity | PASS |
| CloudTrail auditing | PASS |

## 7. Limitations and Production Recommendations

- Implement trusted HTTPS using ACM and custom DNS.
- Encrypt traffic between internal application tiers.
- Further restrict outbound security group permissions.
- Use a dedicated least-privilege database user.
- Implement centralized security logging.
- Validate WAF rate limit enforcement.
- Perform additional security and recovery testing.

These controls were implemented and assessed within
a temporary portfolio environment using synthetic data.

No formal security certification or production
readiness assessment is claimed.

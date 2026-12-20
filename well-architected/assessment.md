# AWS Well-Architected Framework Assessment

## Flagship Project 01
Secure, Highly Available Three-Tier AWS Architecture

Assessment Date: December 19, 2026

## 1. Operational Excellence

### Implementation
- Resource tagging and infrastructure inventory.
- Documented implementation and testing procedures.
- CloudWatch monitoring and application error alarm.
- CloudTrail management event auditing.
- Systems Manager Fleet Manager and Session Manager.

### Validation
- Infrastructure metrics successfully reviewed.
- Four EC2 managed nodes verified online.
- Secure Session Manager connectivity validated.
- CloudTrail infrastructure creation event verified.

Status: PARTIAL - Baseline operational controls validated.

### Risks and Improvements
- Implement centralized application logging.
- Automate infrastructure deployment and operational tasks.
- Develop production incident response runbooks.

## 2. Security

### Implementation
- Network segmentation using public and private subnets.
- Security group references between application tiers.
- No public IP addresses on EC2 instances or RDS.
- Restricted public ALB ingress.
- IMDSv2 and scoped IAM roles.
- AWS Secrets Manager for database credentials.
- Encrypted EBS volumes and RDS storage.
- TLS-encrypted database connectivity.
- AWS WAF custom blocking and rate-based rules.

### Validation
- IAM permission simulation passed.
- WAF URI blocking returned HTTP 403.
- Database TLS reported true in all five acceptance requests.
- Private administrative connectivity validated.

Status: PARTIAL - Baseline security controls validated.

### Risks and Improvements
- Implement trusted HTTPS using ACM and custom DNS.
- Enable encryption between internal application tiers.
- Replace the master database user with a dedicated,
  least-privilege application database user.
- Restrict outbound security group rules.
- Validate WAF rate limit enforcement.

## 3. Reliability

### Implementation
- Web and application tiers across two Availability Zones.
- Application Load Balancers and health checks.
- Auto Scaling Groups with automatic instance replacement.
- RDS MySQL Multi-AZ deployment.
- Encrypted automated backups with one-day retention.

### Validation
- Both web and application tiers handled requests across AZs.
- Terminated web instance was automatically replaced.
- Two healthy web targets were restored.
- RDS Multi-AZ failover completed successfully.
- Application connectivity and database TLS recovered.
- Automated backup configuration verified.

Status: PARTIAL - Instance and database recovery validated.

### Risks and Improvements
- Single NAT Gateway creates an egress dependency.
- Deploy independent NAT Gateways per AZ where justified.
- Define production RTO and RPO requirements.
- Perform database restoration and data recovery tests.
- Validate full Availability Zone failure scenarios.
- Evaluate multi-Region recovery if business requirements
  justify it.

## 4. Performance Efficiency

### Implementation
- Independent web, application and database tiers.
- Public and internal Application Load Balancers.
- Request-based target tracking scaling policy.
- Bounded web tier capacity of two to three instances.
- CloudWatch performance monitoring.

### Validation
- Five of five acceptance requests returned HTTP 200.
- Both web and application instances handled traffic.
- EC2 CPU utilization remained approximately 0.20%-0.25%
  during the observed light workload.
- Automatic scaling policy and managed alarms configured.
- Automatic scale-out and scale-in testing remain pending.

Status: PARTIAL - Functional performance validated.

### Risks and Improvements
- Perform realistic workload and latency testing.
- Establish application performance baselines.
- Tune scaling thresholds using measured demand.
- Evaluate instance rightsizing.

## 5. Cost Optimization

### Implementation
- Small EC2 and RDS instance types.
- Bounded Auto Scaling Group capacity.
- Single NAT Gateway as a documented lab trade-off.
- Avoided unnecessary paid logging and optional services.
- Temporary infrastructure with planned resource cleanup.

### Validation
- Resource capacity limits verified.
- Unnecessary managed services avoided.
- Final cost reconciliation and cleanup remain pending.

Status: PARTIAL - Cost-conscious design implemented.

### Risks and Improvements
- Compare estimated costs against actual AWS charges.
- Evaluate NAT Gateway and VPC endpoint costs.
- Rightsize resources based on sustained utilization.
- Remove all temporary infrastructure after testing.

## 6. Sustainability

### Implementation
- Small infrastructure footprint.
- Demand-based web scaling policy.
- Bounded compute capacity.
- Temporary deployment lifecycle.

### Validation
- Low baseline EC2 CPU utilization observed.
- Demand-based scaling configured.
- Automatic scaling behaviour and final cleanup remain pending.

Status: PARTIAL - Sustainability measures implemented.

### Risks and Improvements
- Measure utilization under realistic workloads.
- Minimize unnecessary idle capacity.
- Evaluate energy-efficient instance families.
- Automate temporary resource cleanup.

## Overall Assessment

The architecture demonstrates practical application of all
six AWS Well-Architected Framework pillars within a
controlled portfolio environment.

Functional connectivity, load distribution, network
isolation, IAM permissions, database TLS, WAF URI blocking,
infrastructure monitoring, automatic instance replacement
and RDS Multi-AZ failover have been validated.

The assessment acknowledges architectural trade-offs,
untested scenarios and production improvement opportunities.

This is a self-assessment of a temporary portfolio lab,
not a formal AWS Well-Architected Review or certification
of production readiness.
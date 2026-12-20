# Secure, Highly Available Three-Tier Architecture on AWS

**Flagship Project 01 | Independent AWS Cloud Infrastructure Architecture Portfolio Lab**

This project demonstrates the design, implementation and validation of a secure, multi-tier AWS infrastructure environment for a simulated retailer modernization scenario. The workload is synthetic and was deployed in a personal AWS account in US East (N. Virginia).

**Project status:** Infrastructure implemented and practical testing completed on December 19, 2026. The environment is temporarily retained for demonstrations; resource cleanup and final cost reconciliation are pending.

## Business problem

A fictional retailer requires a resilient web application foundation that can isolate application and database workloads, distribute requests across Availability Zones, recover from component failures and adjust web-tier capacity as demand changes.

The design balances availability, security, operational visibility and cost within a controlled lab scope rather than claiming production readiness.

## Architecture

The deployment spans two Availability Zones and eight subnets in one VPC:

```mermaid
flowchart LR
    C[Authorized tester] --> P[Public ALB + AWS WAF]
    P --> W[Private web tier / EC2 ASG]
    W --> I[Internal ALB]
    I --> A[Private application tier / EC2 ASG]
    A --> D[(Private RDS MySQL Multi-AZ)]
    A -. Scoped IAM .-> S[Secrets Manager]
```

The public ALB accepts HTTP from an authorized tester IP only. The web tier uses NGINX, and the application tier uses a lightweight Python service to verify database connectivity and TLS. EC2 instances have no public IP addresses; the RDS subnets are isolated from internet routing. A single NAT Gateway provides outbound connectivity for the web and application tiers as a documented lab trade-off.

### Detailed AWS Infrastructure Architecture

![Detailed AWS Architecture](architecture/architecture.png)

[View editable Excalidraw design](architecture/architecture.excalidraw)

## Architecture and service decisions

| Area | Implementation |
|---|---|
| Networking | VPC, eight subnets, Internet Gateway, NAT Gateway, route tables and tier-specific security groups |
| Compute | Amazon Linux 2023, EC2 launch templates, two Auto Scaling Groups and private instances |
| Load balancing | Internet-facing and internal Application Load Balancers with health checks |
| Elasticity | Web-tier target tracking on ALB requests per target, bounded to 2–3 instances |
| Database | RDS MySQL Multi-AZ DB instance, encrypted storage and one-day automated backup retention |
| Security | Scoped IAM, Secrets Manager, IMDSv2, EBS encryption, database TLS and AWS WAF |
| Operations | CloudWatch metrics and alarms, CloudTrail Event history and Systems Manager Session Manager |
| Infrastructure as Code | CloudFormation baseline reference template validated through the AWS CLI; not deployed |

## Measured results

| Test | Observed result |
|---|---|
| Functional connectivity | 5/5 HTTP 200 responses with database connectivity and reported TLS enabled |
| Multi-AZ traffic distribution | Both web instances and both application instances served requests |
| Automatic instance replacement | ASG detected a terminated web instance, launched a replacement and restored two healthy targets |
| Controlled web load test | 1,427/1,427 HTTP 200 responses; zero failures over approximately eight minutes |
| Automatic scale-out | Capacity increased from 2 to 3; successful launch activity took 3 minutes 4 seconds; three healthy targets verified |
| Automatic scale-in | Capacity returned from 3 to 2; successful termination activity took 1 minute 12 seconds |
| RDS Multi-AZ failover | Start and completion events recorded approximately one minute apart; application connectivity and reported database TLS recovered |
| WAF URI blocking | Normal application request allowed; `/blocked-demo` returned HTTP 403 |
| IAM access simulation | Application role allowed scoped secret access; web role denied |
| Secure administration | Four managed nodes online; Session Manager access validated without inbound SSH |
| Infrastructure auditing | CloudTrail load balancer creation event verified |
| IaC validation | AWS CloudFormation `validate-template` succeeded; no duplicate stack deployed |

The controlled load test targeted the web `/health` endpoint only, not the full application or database. Scaling activity durations are measured from ASG activity start to completion, not from the first traffic change. Exact application downtime during failover and instance replacement was not established. No production SLA, RTO or RPO is claimed.

## Architectural trade-offs and limitations

- Trusted public HTTPS and custom DNS were deferred because no owned domain was available. Client-to-ALB and internal application traffic use HTTP; database TLS was verified separately.
- One NAT Gateway reduces lab cost but creates an egress availability dependency. A production design should evaluate independent AZ egress paths.
- Database master credentials are a lab exception; a production application should use a dedicated least-privilege database identity and tighter outbound controls.
- WAF rate limiting and the application error alarm were configured but their enforcement/triggering were not intentionally tested.
- Automated backups and restorable time were verified; a restore and persistent data-loss test were not performed.
- The deployment is single-Region; a full AZ outage and sustained production performance were not tested.
- The CloudFormation template is a baseline reference, not evidence of a successful live IaC deployment. The six-pillar assessment is a lab self-assessment, not a formal AWS Well-Architected Review.

## Repository documentation

The repository will include the architecture diagram and decisions, sanitized implementation notes and scripts, test results and selected redacted evidence, a six-pillar Well-Architected assessment, and the CloudFormation reference template. Links to these artifacts will be added as their sanitized copies are uploaded and verified.

## Cost and lifecycle

The environment uses small instance types, bounded capacity and no optional paid request-logging destination. It is being retained temporarily for demonstrations. Final teardown, residual resource verification and actual cost reconciliation will be documented after the environment is removed.

## Project context

Independent hands-on architecture portfolio exercise using a fictional business scenario. All application data is synthetic. No customer deployment, employment delivery or production readiness is claimed. The public repository is a documentation showcase, not a live application endpoint.

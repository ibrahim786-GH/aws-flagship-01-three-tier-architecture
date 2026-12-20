# Secure, Highly Available Three-Tier Architecture on AWS

**Flagship Project 01 | Independent AWS Cloud Infrastructure Architecture Portfolio Lab**

This project demonstrates the design, implementation and validation of a secure, multi-tier AWS infrastructure environment for a simulated retailer modernization scenario. The workload is synthetic and was deployed in a personal AWS account in US East (N. Virginia).

**Project status:** Architecture design, infrastructure implementation, practical testing and technical documentation completed on December 19, 2026.

## Business Problem

A fictional retailer requires a resilient web application foundation that can isolate application and database workloads, distribute requests across Availability Zones, recover from component failures and adjust web-tier capacity as demand changes.

The design balances availability, security, operational visibility and cost within a controlled lab scope rather than claiming production readiness.

## Architecture

The deployment spans two Availability Zones and eight subnets within a dedicated Amazon VPC.

```mermaid
flowchart LR
    C[Authorized tester] --> P[Public ALB + AWS WAF]
    P --> W[Private web tier / EC2 ASG]
    W --> I[Internal ALB]
    I --> A[Private application tier / EC2 ASG]
    A --> D[(Private RDS MySQL Multi-AZ)]
    A -. Scoped IAM .-> S[Secrets Manager]
```

The public ALB accepts HTTP from an authorized tester IP only. The web tier uses NGINX, and the application tier uses a lightweight Python service to verify database connectivity and TLS.

EC2 instances have no public IP addresses, and the RDS subnets are isolated from internet routing. A single NAT Gateway provides outbound connectivity for the web and application tiers as a documented lab trade-off.

### Detailed AWS Infrastructure Architecture

![Detailed AWS Architecture](architecture/architecture.png)

[View editable Excalidraw design](architecture/architecture.excalidraw)

## Architecture and Service Decisions

| Area | Implementation |
|---|---|
| Networking | VPC, eight subnets, Internet Gateway, NAT Gateway, route tables and tier-specific security groups |
| Compute | Amazon Linux 2023, EC2 launch templates, two Auto Scaling Groups and private instances |
| Load Balancing | Internet-facing and internal Application Load Balancers with health checks |
| Elasticity | Web-tier target tracking on ALB requests per target, bounded to 2–3 instances |
| Database | RDS MySQL Multi-AZ DB instance, encrypted storage and one-day automated backup retention |
| Security | Scoped IAM, Secrets Manager, IMDSv2, EBS encryption, database TLS and AWS WAF |
| Operations | CloudWatch metrics and alarms, CloudTrail Event history and Systems Manager Session Manager |
| Infrastructure as Code | CloudFormation baseline reference template validated through the AWS CLI; not deployed |

## Measured Results

| Test | Observed Result |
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

The controlled load test targeted the web `/health` endpoint only, not the full application or database.

Scaling activity durations are measured from ASG activity start to completion, not from the first traffic change.

Exact application downtime during failover and instance replacement was not established. No production SLA, RTO or RPO is claimed.

## AWS Well-Architected Framework

The architecture was assessed against all six pillars of the AWS Well-Architected Framework.

| Pillar | Architectural Implementation |
|---|---|
| Operational Excellence | CloudWatch monitoring, CloudTrail auditing, Systems Manager and documented operational procedures |
| Security | Network isolation, scoped IAM permissions, encryption, Secrets Manager, IMDSv2 and AWS WAF |
| Reliability | Multi-AZ deployment, load balancing, automatic instance replacement and RDS failover |
| Performance Efficiency | Health-based traffic distribution, demand-based Auto Scaling and controlled performance testing |
| Cost Optimization | Small instance types, bounded scaling capacity and documented infrastructure cost trade-offs |
| Sustainability | Demand-based resource scaling, controlled infrastructure consumption and lifecycle management |

[View the detailed six-pillar Well-Architected assessment](well-architected/assessment.md)

## Architectural Trade-Offs and Limitations

- Trusted public HTTPS and custom DNS were deferred because no owned domain was available. Client-to-ALB and internal application traffic use HTTP; database TLS was verified separately.

- One NAT Gateway reduces lab cost but creates an egress availability dependency. A production design should evaluate independent Availability Zone egress paths.

- Database master credentials are a lab exception. A production application should use a dedicated least-privilege database identity and tighter outbound controls.

- WAF rate limiting and the application error alarm were configured, but their enforcement and triggering were not intentionally tested.

- Automated backups and restorable time were verified; a restore and persistent data-loss test were not performed.

- The deployment is single-Region. A full Availability Zone outage and sustained production performance were not tested.

- The CloudFormation template is a baseline reference, not evidence of a successful live Infrastructure as Code deployment.

- The six-pillar assessment is an independent architectural self-assessment, not a formal AWS Well-Architected Review.

## Cost and Lifecycle Management

The architecture incorporates cost-conscious resource selection, bounded Auto Scaling capacity and controlled infrastructure consumption.

Key cost optimization decisions include:

- Selecting small EC2 and RDS instance types appropriate for the lab workload.
- Maintaining bounded Auto Scaling capacity to control infrastructure consumption.
- Using a single NAT Gateway as a documented availability and cost trade-off.
- Avoiding unnecessary paid logging destinations and optional infrastructure components.
- Validating the CloudFormation template without deploying duplicate resources.

Cost estimates, optimization decisions and structured resource decommissioning procedures are documented as part of responsible cloud infrastructure lifecycle management.

Final actual AWS charges and decommissioning verification are not included in the current assessment.

- [Cost Analysis](cost-analysis/estimate-and-actual.md)
- [Resource Lifecycle Management](cleanup/verification.md)

## Key Architectural Outcomes

- Designed and implemented an isolated three-tier AWS infrastructure architecture across two Availability Zones.
- Demonstrated high availability through load balancing and automatic EC2 instance replacement.
- Validated automatic web-tier scale-out and scale-in based on application traffic demand.
- Successfully processed 1,427 controlled web health-check requests with zero failures.
- Demonstrated database resilience through controlled RDS Multi-AZ failover.
- Implemented defence-in-depth security controls using network segmentation, IAM, encryption and AWS WAF.
- Established infrastructure monitoring, secure administration and management event auditing.
- Developed and validated a reusable AWS CloudFormation baseline reference template.
- Evaluated architectural decisions and trade-offs against all six AWS Well-Architected pillars.

## Repository Documentation

| Section | Description |
|---|---|
| [Architecture](architecture/) | Detailed architecture diagram and design decisions |
| [Implementation](implementation/) | Infrastructure implementation and resource inventory |
| [Bootstrap Scripts](scripts/) | Reusable EC2 initialization scripts and IAM policy |
| [Testing](testing/) | Application and infrastructure testing methodology |
| [Evidence](evidence/) | Implementation screenshots and validation results |
| [Security](security/guardrails.md) | Defence-in-depth security controls and guardrails |
| [Cost Analysis](cost-analysis/estimate-and-actual.md) | Infrastructure cost estimates and optimization decisions |
| [Well-Architected](well-architected/) | Assessment against all six AWS Well-Architected pillars |
| [CloudFormation](cloudformation/) | Validated Infrastructure as Code reference template |
| [Lifecycle Management](cleanup/verification.md) | Resource decommissioning and verification procedure |

## Project Context

This project is an independent, hands-on cloud infrastructure architecture portfolio exercise using a fictional business scenario.

All application data is synthetic. No customer deployment, employment delivery or production readiness is claimed.

The public repository serves as a technical documentation and architectural competency showcase, not a live application endpoint.

## Author

**Ibrahim Quadri**

AWS Solutions Architect | Cloud Infrastructure Architecture

Focused on designing secure, resilient, scalable and cost-efficient AWS infrastructure solutions aligned with the AWS Well-Architected Framework.

Core areas of focus:
- Cloud Infrastructure Architecture
- Cloud Networking and Security
- High Availability and Fault Tolerance
- Infrastructure as Code
- Cloud Migration and Modernization
- Cloud Governance and Cost Optimization

This project was independently designed, implemented, tested and documented as part of a professional AWS cloud infrastructure architecture portfolio.

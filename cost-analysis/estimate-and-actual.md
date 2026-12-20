# AWS Cost Analysis and Optimization

## Flagship Project 01

Region: US East (N. Virginia) - us-east-1
Pricing model: On-Demand
Currency: USD
Estimate date: December 19, 2026

## Estimated Daily Infrastructure Cost

| AWS Resource | Configuration | Estimated Daily Cost |
|---|---|---:|
| Amazon EC2 | 4 x t3.micro | $1.00 |
| Application Load Balancers | 2 ALBs | $1.08 |
| NAT Gateway | 1 zonal gateway | $1.08 |
| Amazon RDS | MySQL db.t3.micro Multi-AZ | $0.82 |
| Public IPv4 | Estimated 3 addresses | $0.36 |
| Supporting resources and light usage | EBS, RDS storage, WAF, Secrets Manager, CloudWatch and variable charges | $0.50-$1.00 |
| Total | Baseline infrastructure | $4.84-$5.34 |

These figures are approximate planning estimates, not
actual AWS billing charges. Usage, data transfer, credits,
taxes and additional scaling may affect the final cost.

## Cost Optimization Decisions

- Selected small EC2 and RDS instance types.
- Bounded web Auto Scaling capacity between two and three.
- Maintained two application instances for high availability.
- Used one NAT Gateway as a documented lab trade-off.
- Used basic EC2 monitoring.
- Avoided unnecessary paid logging services.
- Avoided purchasing a custom domain.
- Validated CloudFormation without deploying duplicate resources.

## Estimated Additional Demonstration Costs

| Retention Period | Estimated Cost |
|---|---:|
| 1 day | $4.84-$5.34 |
| 3 days | $14.52-$16.02 |
| 4 days | $19.36-$21.36 |

## Actual AWS Costs

Status: Pending final reconciliation.

The infrastructure is temporarily retained for educational
demonstrations. Actual charges will be recorded after
resource cleanup using AWS Billing and Cost Explorer.

## Production Recommendations

- Evaluate instance rightsizing using utilization metrics.
- Evaluate Savings Plans and Reserved Instances.
- Compare NAT Gateway and VPC endpoint costs.
- Balance availability requirements against operating costs.
- Establish budgets and cost allocation tags.
- Automate temporary environment cleanup.

## Pricing References

- https://calculator.aws/
- https://aws.amazon.com/ec2/pricing/
- https://aws.amazon.com/rds/mysql/pricing/
- https://aws.amazon.com/elasticloadbalancing/pricing/
- https://aws.amazon.com/vpc/pricing/
- https://aws.amazon.com/waf/pricing/

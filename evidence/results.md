# Testing and Validation Results

## Flagship Project 01

| Test | Expected Result | Actual Result | Status |
|---|---|---|---|
|Application connectivity|HTTP 200|5/5 requests returned HTTP 200|PASS|
|Load balancer health|Healthy targets|2 healthy targets per ALB, 0 unhealthy|PASS|
|Web tier load distribution|Traffic distributed across both AZs|Both web instances handled requests|PASS|
|Application tier load distribution|Traffic distributed across both AZs|Both application instances handled requests|PASS|
|Database connectivity|Successful RDS connection|5/5 successful database responses|PASS|
|Database TLS|Encrypted database connection|database\_tls reported true in 5/5 requests|PASS|
|Instance replacement|Automatic replacement|Terminated web EC2 instance automatically replaced; two healthy targets restored; continuous application availability not established|PASS|
|Auto Scaling - scale-out|Automatic increase from 2 to 3 instances|AlarmHigh triggered automatic scale-out; launch activity completed in 3 min 4 sec; three healthy targets verified|PASS|
|Auto Scaling - scale-in|Automatic decrease from 3 to 2 instances|AlarmLow triggered automatic scale-in; termination activity completed in 1 min 12 sec; desired capacity returned to 2|PASS|
|Controlled web load test|Successful HTTP responses under increased demand|1,427/1,427 HTTP 200 responses from /health; zero failed requests over approximately 8 minutes|PASS|
|RDS failover|Database recovery|Failover started at 22:18 and completed at 22:19 UTC (minute-resolution events); application connectivity and database TLS recovered|PASS|
|RDS automated backups|Active encrypted backups|1-day retention and restorable time verified; actual restore not tested|PASS|
|Security validation|Restricted network access|IP-restricted ingress, private EC2 and RDS verified|PASS|
|IAM web role|Secret access denied|Denied in IAM Policy Simulator|PASS|
|IAM application role|Secret access allowed|Allowed in IAM Policy Simulator|PASS|
|AWS WAF URI blocking|HTTP 403 for /blocked-demo|HTTP 403 Forbidden|PASS|
|AWS WAF normal request|Normal application access|Application accessible|PASS|
|AWS WAF rate limiting|Block excessive requests|Rule configured, enforcement not tested|NOT RUN|
|Trusted public HTTPS|Encrypted client-to-ALB connection|Deferred due to absence of owned domain|NOT RUN|
|Unauthorized external IP test|Connection blocked|Optional test not performed|NOT RUN|
|CloudWatch monitoring|Infrastructure metrics available|ALB, ASG, EC2 and RDS metrics verified|PASS|
|CloudWatch error alarm|Application error detection|Alarm configured, triggering not tested|Configured|
|Systems Manager|Private administrative access|Four managed nodes online and successful session|PASS|
|CloudTrail auditing|Infrastructure API event recorded|CreateLoadBalancer event verified|PASS|
|CloudFormation template validation|Valid AWS template|AWS CLI validate-template completed successfully|PASS|
|CloudFormation stack deployment|Infrastructure deployment through IaC|Reference template validated but not deployed to avoid duplicate costs|NOT RUN|
|Resource cleanup|No remaining project infrastructure|Pending verification after teardown|Pending|

## Functional Acceptance Test Summary

* Test date: December 19, 2026
* Test window: 20:27:20 - 20:27:28 UTC
* Total requests: 5
* Successful requests: 5
* Failed requests: 0
* Observed success rate: 100%
* Web instances responding: 2 of 2
* Application instances responding: 2 of 2
* Database connectivity: Successful
* Database TLS: Reported true

## Resilience and Elasticity Test Summary

* Test date: December 19, 2026
* EC2 self-healing: automatic replacement initiated 2 seconds after failure detection; replacement launch activity completed at 22:07:52 UTC. Two healthy web targets restored. Exact application interruption not determined.
* Load test: PowerShell alternative to Python; approximately 8 minutes against the web `/health` endpoint, 1,427 successful requests, zero failed requests, 100% observed success rate, approximately 2.97 requests per second.
* Scale-out: desired capacity 2 to 3 (50% increase); AlarmHigh triggered at 23:04:24 UTC; launch activity 23:04:36–23:07:40 UTC (3 minutes 4 seconds); three healthy targets verified.
* Scale-in: desired capacity 3 to 2; AlarmLow triggered at 23:24:14 UTC; termination activity 23:24:21–23:25:33 UTC (1 minute 12 seconds).
* RDS failover: start 22:18 UTC, completion 22:19 UTC (approximately one minute based on minute-resolution event timestamps); three consecutive successful database/TLS responses at 22:20:57, 22:21:02 and 22:21:07 UTC. Exact application downtime not determined.
* RDS automated backups: active, encrypted, one-day retention, restorable time verified. Database restoration and data-loss recovery not tested.

The load test validates the web health endpoint, not full application or database performance. Scaling activity durations exclude the time spent evaluating alarm thresholds. These are observed lab results, not production availability or recovery guarantees.

## Evidence References

* E01 - Network infrastructure
* E02 - Security groups
* E03 - RDS database
* E04 - IAM and Secrets Manager
* E05 - Application Load Balancers
* E06 - Application launch template
* E07 - Web launch template
* E08 - Auto Scaling Groups
* E09 - Automatic scaling policy
* E10 - Restricted HTTP connectivity
* E11 - AWS WAF
* E12 - Monitoring and auditing
* E13 - Functional acceptance testing
* E14 - EC2 self-healing, controlled load test and automatic scaling
* E15 - RDS failover, application recovery and automated backups
* E16 - CloudFormation template validation

## Conclusion

The deployed three-tier architecture successfully demonstrated
end-to-end application connectivity, multi-AZ traffic
distribution, database TLS, network isolation, scoped IAM
permissions, application-layer security and infrastructure
observability.

Automatic EC2 replacement, demand-based scale-out and scale-in, and RDS Multi-AZ failover and application recovery were also demonstrated. CloudFormation template validation succeeded without deploying duplicate infrastructure.

Trusted public HTTPS, WAF rate-limit enforcement, the optional unauthorized external IP test and live CloudFormation deployment were not performed. The application error alarm was configured but not deliberately triggered. No full AZ failure, persistent data restoration, or zero-downtime guarantee is claimed.

Resource cleanup and final verification remain pending.


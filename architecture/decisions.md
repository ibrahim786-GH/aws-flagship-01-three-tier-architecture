# Architecture Decision Records (ADRs)

## ADR-01: Application Load Balancer

## ADR-02: EC2 and Auto Scaling

## ADR-03: RDS MySQL Multi-AZ

## ADR-04: NAT Gateway and Network Design

## ADR-05: IAM and Secrets Manager

## ADR-06: Console-First Implementation

## ADR-07: Security and Encryption

ADR-08: Cost Optimization

---

For each decision, document:

* Business requirement:
* Selected solution:
* Alternatives considered:
* Technical justification:
* Trade-offs:
* Validation evidence:





\## Deferred HTTPS Implementation



Restricted HTTP is retained for this temporary lab because

no custom domain is owned.



Public ALB access is restricted to the authorized tester's IP.

Only synthetic, non-sensitive data is used.



Production recommendation: implement ACM, custom DNS,

HTTPS on port 443 and HTTP-to-HTTPS redirection.



Restricted HTTP connectivity: PASS.

Database connectivity: PASS.

Trusted HTTPS: NOT RUN.


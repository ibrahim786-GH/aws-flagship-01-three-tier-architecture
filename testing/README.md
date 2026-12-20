# Application and Infrastructure Testing

## Flagship Project 01

Testing was performed against a controlled, independently
deployed AWS portfolio environment.

## Testing Scenarios

- End-to-end application connectivity
- Multi-AZ load distribution
- Database connectivity and TLS
- EC2 automatic instance replacement
- Automatic scale-out and scale-in
- RDS Multi-AZ failover
- AWS WAF request filtering

## Controlled Load Test Results

- Duration: Approximately 8 minutes
- Total requests: 1,427
- Successful HTTP 200 responses: 1,427
- Failed requests: 0
- Observed success rate: 100%
- Automatic scaling: 2 to 3 to 2 web instances

The actual load test was executed using Windows PowerShell.
The Python script is retained as an alternative reference.

Testing was limited to the owned lab environment.

## Validation Results

[Full Testing and Validation Results](../evidence/results.md)

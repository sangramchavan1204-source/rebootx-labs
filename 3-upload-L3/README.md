# RebootX IT Academy - Production Support Labs

Hands-on labs for Application Support and Production Support Engineers (L1, L2, L3).

All labs: https://killercoda.com/rebootx-it

## L1 - Monitoring, logs and first response

| No. | Lab | Skill | Minutes |
|---|---|---|---|
| 01 | [Morning server health check](https://killercoda.com/rebootx-it/scenario/l1-01-morning-health-check) | Record hostname, CPU, memory and disk before the shift handover | 10 |
| 02 | [Find the file filling the disk](https://killercoda.com/rebootx-it/scenario/l1-02-find-large-files) | Locate the largest file under an application directory | 10 |
| 03 | [Count errors in a time window](https://killercoda.com/rebootx-it/scenario/l1-03-log-time-window) | Filter an application log by time and severity | 10 |
| 04 | [Permission denied on a config file](https://killercoda.com/rebootx-it/scenario/l1-04-permission-denied) | Fix file ownership and mode without opening it to everyone | 10 |
| 05 | [Find a process and its port](https://killercoda.com/rebootx-it/scenario/l1-05-process-and-port) | Identify the PID and listening port of a running application | 10 |
| 06 | [Payment service is down](https://killercoda.com/rebootx-it/scenario/l1-06-service-down) | Start a stopped service and make it survive a reboot | 10 |
| 07 | [Check application URLs](https://killercoda.com/rebootx-it/scenario/l1-07-url-health-check) | Use curl to find which endpoints are failing | 10 |
| 08 | [Missing and empty feed files](https://killercoda.com/rebootx-it/scenario/l1-08-missing-feed-files) | Compare received files with the expected list | 15 |
| 09 | [Compress and archive old logs](https://killercoda.com/rebootx-it/scenario/l1-09-archive-old-logs) | Housekeeping of logs older than 7 days | 15 |
| 10 | [Triage an incident ticket](https://killercoda.com/rebootx-it/scenario/l1-10-incident-triage) | Find impact, start time and priority from an alert and a log | 15 |

## L2 - Troubleshooting and fixing

| No. | Lab | Skill | Minutes |
|---|---|---|---|
| 01 | [Filesystem 100% full](https://killercoda.com/rebootx-it/scenario/l2-01-disk-full) | Free space safely without touching live data | 15 |
| 02 | [High CPU on the payment server](https://killercoda.com/rebootx-it/scenario/l2-02-high-cpu) | Find and stop a runaway process without harming the live service | 15 |
| 03 | [Service fails to start](https://killercoda.com/rebootx-it/scenario/l2-03-service-wont-start) | Read systemd errors and fix two faults in a service | 20 |
| 04 | [Address already in use](https://killercoda.com/rebootx-it/scenario/l2-04-port-conflict) | Free a port taken by a forgotten test process | 15 |
| 05 | [Find the slowest API](https://killercoda.com/rebootx-it/scenario/l2-05-slow-endpoint) | Calculate average response time from an access log | 15 |
| 06 | [Analyse a spike of 5xx errors](https://killercoda.com/rebootx-it/scenario/l2-06-http-5xx-analysis) | Find the failing endpoint and the busiest client | 15 |
| 07 | [Backup job fails in cron](https://killercoda.com/rebootx-it/scenario/l2-07-cron-job-failed) | Fix a script that works by hand but not from cron | 20 |
| 08 | [Investigate payments with SQL](https://killercoda.com/rebootx-it/scenario/l2-08-sql-failed-payments) | Query a database for failed and stuck transactions | 20 |
| 09 | [Application cannot reach the database](https://killercoda.com/rebootx-it/scenario/l2-09-db-connection-failed) | Trace a connection error to a wrong setting | 20 |
| 10 | [Write a health check script](https://killercoda.com/rebootx-it/scenario/l2-10-health-check-script) | Create a monitoring script with correct exit codes | 25 |
| 11 | [Configure log rotation](https://killercoda.com/rebootx-it/scenario/l2-11-log-rotation) | Stop a log from filling the disk again | 20 |
| 12 | [SSL certificates close to expiry](https://killercoda.com/rebootx-it/scenario/l2-12-ssl-certificate-expiry) | Find certificates that expire within 30 days | 15 |
| 13 | [Batch job rejects a CSV feed](https://killercoda.com/rebootx-it/scenario/l2-13-bad-feed-records) | Separate good records from bad ones | 20 |

## L3 - Root cause, releases and platforms

| No. | Lab | Skill | Minutes |
|---|---|---|---|
| 01 | [Disk full but no large files](https://killercoda.com/rebootx-it/scenario/l3-01-deleted-file-holding-disk) | Release space held by a deleted file | 20 |
| 02 | [Too many open files](https://killercoda.com/rebootx-it/scenario/l3-02-too-many-open-files) | Find and raise a file descriptor limit | 25 |
| 03 | [Root cause across three logs](https://killercoda.com/rebootx-it/scenario/l3-03-root-cause-analysis) | Trace a failed transaction from gateway to database | 30 |
| 04 | [Roll back a failed release](https://killercoda.com/rebootx-it/scenario/l3-04-release-rollback) | Restore service by returning to the previous version | 20 |
| 05 | [Docker container keeps exiting](https://killercoda.com/rebootx-it/scenario/l3-05-docker-container-exits) | Diagnose a container that stops at startup | 20 |
| 06 | [Pod in CrashLoopBackOff](https://killercoda.com/rebootx-it/scenario/l3-06-k8s-crashloopbackoff) | Fix a deployment that reads the wrong ConfigMap | 25 |
| 07 | [Kubernetes service not reachable](https://killercoda.com/rebootx-it/scenario/l3-07-k8s-service-no-endpoints) | Fix a service that does not reach its pods | 25 |
| 08 | [Failed rollout and ImagePullBackOff](https://killercoda.com/rebootx-it/scenario/l3-08-k8s-failed-rollout) | Undo a Kubernetes deployment with a bad image | 20 |

## Warm-up

[Find errors in an application log](https://killercoda.com/rebootx-it/scenario/log-errors)

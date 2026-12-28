# Well done!

**What to remember:** `CrashLoopBackOff` is not the cause. It only means that the container keeps exiting and Kubernetes is waiting longer before each restart.

## Interview question

What are common causes of CrashLoopBackOff?

<details><summary>Show answer</summary>

Application error at startup, missing configuration or secret, wrong command, a failing liveness probe, or too little memory (`OOMKilled`).

</details>

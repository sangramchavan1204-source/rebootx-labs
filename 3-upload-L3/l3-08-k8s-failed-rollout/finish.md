# Well done!

**What to remember:** The rolling update kept the old pods until the new one was ready, so users saw no outage.

## Interview question

What are the common causes of ImagePullBackOff?

<details><summary>Show answer</summary>

Wrong image name or tag, a private registry without `imagePullSecrets`, no network access to the registry, or a pull rate limit.

</details>

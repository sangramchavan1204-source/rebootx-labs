# Well done!

**What to remember:** A service finds pods by labels. No endpoints means a selector or readiness problem. Endpoints with a refused connection point to the wrong `targetPort`.

## Interview question

What is the difference between `port` and `targetPort`?

<details><summary>Show answer</summary>

`port` is what clients use on the service. `targetPort` is the port on the container that receives the traffic.

</details>

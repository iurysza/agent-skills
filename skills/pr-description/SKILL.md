---
name: pr-description
description: Creates concise, human-readable pull request descriptions. Use whenever opening a PR or drafting, rewriting, improving, or updating a PR description, comment, or review.
metadata:
  category: writing-style
---

# PR description

## Permissions

Draft the description without editing GitHub unless asked. When updating a PR, keep its title unless asked to change it.

## Communicating clearly

Write for an intelligent but low-context reader. The reviewer has not seen your chat, tool calls, reasoning, or the files you opened, and may be switching in from other work. Make the description self-contained so they can review and decide without digging for context.

- **Put key points first.** Open with what broke or why the PR exists, not the diff mechanics. Order sentences with progressive disclosure: never drop an undefined reference in line 1 that only makes sense on line 12.
- **Write in plain, full sentences.** Use ASD-STE100 Simplified Technical English: short sentences, one idea per sentence, active voice, and the same word for the same thing. Do not invent terms or abbreviations, and expand project shorthand once.
- **Prefer flowing prose over bullet walls.** Use short paragraphs where ideas connect, and keep bullets for lists of separate items.
- **Do not narrate the diff.** Leave out exact old/new IDs, full file paths, config keys, and literal flags that the diff already shows. Use backticks only for exact names the reviewer needs to recognize, never stacked into one dense sentence.
- **Link GitHub objects.** In PR bodies, comments, and reviews, write pull requests, issues, commits, files, and code locations as Markdown links whenever you can build a URL. For code, use permalinks with line numbers. Do not write these as plain code spans. Use code spans only for identifiers that have no URL.

  Bad: The CronJob itself is already merged in `example-org/infra#1234`.

  Good: The CronJob itself is already merged in [example-org/infra#1234](https://github.com/example-org/infra/pull/1234).

- **Show proof, not claims.** Always explain how you verified correctness using real evidence a reviewer cares about: a bug reproduction before and after, a real command or build you ran, or a live check. Describe tests by the behavior they protect, never test counts or "all tests pass". Never claim a check you did not run; if something can only be verified after merge or deploy, say so plainly.
- **Stay concise.** Write in first person for what you found, changed, and checked. No em dashes, emoji, repeating the PR title, or padding a small change.

## Structure

Follow the repository's PR template when it has required sections or checks. Otherwise use three short sections:

- `### What`: why the change exists, in one or two plain sentences.
- `### Fix` (or `### Change`): what changed and why, plus anything the reviewer needs to watch out for. Reference a file path only when it genuinely helps navigate a multi-file change.
- `### Verification`: concrete proof that the change works, plus anything that could not be checked locally.

## Examples

### Bug fix

Too dense (narrates the diff, gives no proof):

> Updates `RetryInterceptor.kt` (`maxAttempts` 3 -> 1 for `HTTP 400`), adds `isRetryable()` check in `NetworkClient.kt`, updates `RetryInterceptorTest.kt`. All tests pass.

Clear and self-contained:

> ### What
>
> Checkout retries failed card-validation requests three times, which delays the error screen by about six seconds and sends duplicate failure events to analytics. Validation failures are permanent, so the client should show the error right away.
>
> ### Fix
>
> I changed the retry interceptor to retry only network timeouts and server errors (`5xx`), and stop immediately on client errors (`4xx`). I also added a unit test covering the `400` path so future changes do not re-enable retries for invalid requests. Other retry backoff timings stay the same.
>
> ### Verification
>
> - Ran the checkout network test suite locally (`./gradlew :checkout:testDebugUnitTest`), which now fails if a `400` response triggers a second attempt.
> - Reproduced the bug on a debug build against staging using an expired test card: before this change, the error screen appeared after 6.2s with 3 failed requests in Charles Proxy; after this change, it appears in under 1s with 1 request.
> - Could not verify analytics deduplication in production; I will check the validation-error event count after the next release.

### Follow-up to an earlier PR

Too long (re-explains reused RBAC, scheduling and schedule, mixes bare URLs with links, lists tickets twice, and pads the verification with checks CI already ran):

> ### What
>
> We are moving our heavy Android CI runners from `cluster-dev` to `cluster-live` so builds can reach our internal build cache services on `cluster-live`. To keep the same weekday warm pool we had on the old cluster (avoiding 2.5 to 3 minute cold starts), the warm-pool scaler CronJob needs to run in `ci-runners` on `cluster-live` too.
>
> ### Change
>
> I added a `cluster-live` chart copy of `runner-warm-pool-scaler` targeting `android-linux-live` and registered `cluster.live` in Argo CD. It reuses the exact same least-privilege namespace RBAC, node scheduling, and weekday UTC schedule already merged for `cluster-dev` in [example-org/infra#1234](https://github.com/example-org/infra/pull/1234).
> Both CronJobs start suspended (`suspend: true`), so merging this pull request will not start any extra compute nodes before cutover. Companion pull requests: https://github.com/example-org/clusters/pull/5678 and [example-org/network-policy#910](https://github.com/example-org/network-policy/pull/910). Related tickets: PROJ-100 / PROJ-101.
>
> ### Verification
>
> - Copied the chart templates directly from the `cluster-dev` version that passed `lint-yaml`, `validate-charts` (Kubeconform), and `make-build` in example-org/infra#1234, changing only the target runner scale set name to `-live`.
> - Helm rendering, Kubeconform, yamllint, and Jsonnet manifest generation run in CI on this pull request.
> - Live `kubectl patch` execution will be verified with a manual test Job after example-org/network-policy#910 merges and syncs.

Clear (motivation in two sentences, the change links the prior PR instead of re-describing it, verification covers only what CI ran plus the one manual step left, and every related PR and ticket is an inline link):

> ### What
>
> We moved our heavy Android runners from `cluster-dev` to `cluster-live` so builds can reach our internal build caches on `cluster-live` ([example-org/clusters#5678](https://github.com/example-org/clusters/pull/5678)). To avoid 2.5 to 3 minute cold starts during work hours, we need the warm-pool CronJob on `cluster-live` too.
>
> ### Change
>
> Added the weekday autoscaler for `android-linux-live` on `cluster-live` using the same chart we already [shipped for dev](https://github.com/example-org/infra/pull/1234), and registered it in Argo CD. It starts suspended (`suspend: true`), so merging will not spin up any nodes before cutover.
> The Kubernetes API egress rule is already merged in [example-org/network-policy#910](https://github.com/example-org/network-policy/pull/910). Related ticket: [PROJ-101](https://tracker.example.com/browse/PROJ-101).
>
> ### Verification
>
> - Helm, Kubeconform, yamllint, and Jsonnet generation (`make-build`) all passed in CI on this PR.
> - Once [example-org/clusters#5678](https://github.com/example-org/clusters/pull/5678) applies, I will trigger one manual Job from the suspended CronJob to verify `kubectl patch` works on `cluster-live` before unsuspending.

What the rewrite teaches:

1. **Describe the thing by its job, not its file structure.** "The weekday autoscaler for `android-linux-live`" tells a reviewer what it does right away. "A `cluster-live` chart copy of `runner-warm-pool-scaler` targeting..." makes them parse implementation details first.
2. **Link to prior art instead of re-listing everything.** Linking "the same chart we already shipped for dev" replaced a whole list of RBAC, node pool and schedule details that had not changed.
3. **Cut rhetorical repetition and filler.** Dropping rhythms like "same X, same Y, and same Z" and phrases like "reuses the exact same" removed the AI cadence and cut the word count roughly in half.
4. **Keep technical details only where they answer a reviewer's real question.** Keep `suspend: true`, the runner scale set name, the target cluster and real PR links, because a reviewer needs those exact facts to judge risk. Leave everything else to the diff.

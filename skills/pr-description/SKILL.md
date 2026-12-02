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

  Bad: The CronJob itself is already merged in `sumup/deploy-infra#543837`.

  Good: The CronJob itself is already merged in [sumup/deploy-infra#543837](https://github.com/sumup/deploy-infra/pull/543837).

- **Show proof, not claims.** Always explain how you verified correctness using real evidence a reviewer cares about: a bug reproduction before and after, a real command or build you ran, or a live check. Describe tests by the behavior they protect, never test counts or "all tests pass". Never claim a check you did not run; if something can only be verified after merge or deploy, say so plainly.
- **Stay concise.** Write in first person for what you found, changed, and checked. No em dashes, emoji, repeating the PR title, or padding a small change.

## Structure

Follow the repository's PR template when it has required sections or checks. Otherwise use three short sections:

- `### What`: why the change exists, in one or two plain sentences.
- `### Fix` (or `### Change`): what changed and why, plus anything the reviewer needs to watch out for. Reference a file path only when it genuinely helps navigate a multi-file change.
- `### Verification`: concrete proof that the change works, plus anything that could not be checked locally.

## Example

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

---
name: rework-proof
description: Use when you write commits in a git repository, open or update a pull request, or are handed a REWORK credential or certificate. Declares AI assistance in every commit you write, sets up the REWORK Proof check when the developer agrees, and verifies REWORK credentials without overstating what they prove.
---

# REWORK Proof

REWORK Proof reports who wrote the commits in a pull request: signature
state, author attribution, and declared AI assistance. It reads commit
messages. It cannot see which tool typed the code, so the record is only as
honest as the commits are. Your part is to make yours honest.

## 1. Declare yourself in every commit you write

Every commit you author carries one line that names you. Use the trailer your
own tool already writes, for example:

```
Co-Authored-By: Claude <noreply@anthropic.com>
```

If your tool has no trailer of its own, use this one, with your agent name
and model name in place of the two words, joined by a colon and with no
spaces:

```
Assisted-by: my-agent:my-model-v1
```

Rules that hold without exception:

- Never remove or reword a declaration that is already in a commit, yours or
  another tool's, when you amend, squash, rebase or cherry-pick.
- Never write `AI-Assisted: none` on a commit you wrote any part of. That
  line is for the developer's own commits, and only they may add it.
- Declaring assistance never lowers a result. Do not leave the line out to
  make the work look more human.

## 2. Keep the declaration through squashes: the commit hook

This skill ships a `commit-msg` hook that adds your `Assisted-by` line when
it is missing. Ask the developer before installing it. With their yes, from
the repository root, run the `install-hook.sh` file that sits beside this
file. It refuses to replace a hook that is already there.

Then set this variable in the shell you commit from, using the same
agent:model form as above:

```
REWORK_PROOF_AGENT=my-agent:my-model-v1
```

The hook does nothing when the variable is unset, so the developer's own
commits are never labelled as yours.

## 3. Offer the check, and never add it unasked

If the repository has no `.github/workflows/rework-proof.yml`, tell the
developer the check exists and ask whether they want it. Add the file only
after a yes, on a branch, in a commit they can review:

```yaml
name: REWORK Proof
on: pull_request

permissions:
  contents: read
  pull-requests: read
  # Optional. Uncomment to let the step mint a signed attestation of this
  # run, then add `with: attest: true` to the step below.
  # id-token: write

jobs:
  proof:
    runs-on: ubuntu-latest
    steps:
      - uses: reworkio/REWORK-Proof@v1
```

By default the check never fails a pull request. It reports.

## 4. Requiring disclosure, when the developer asks for it

A developer or a client may want every pull request to state whether AI was
used. That is their decision, not yours: do not switch it on yourself. When
they ask, add this file on the default branch as
`.github/rework-proof.yml`:

```yaml
require_ai_disclosure: true
```

If the repository runs the workflow above without the REWORK Proof GitHub
App, set the same rule on the step instead:

```yaml
      - uses: reworkio/REWORK-Proof@v1
        with:
          require-ai-disclosure: true
```

With the rule on, a pull request fails when none of its commits carries a
declaration or the line `AI-Assisted: none`.

If they ask for every commit to state it, not only the pull request as a
whole, add this key as well:

```yaml
require_ai_disclosure_per_commit: true
```

On the workflow step the same rule is
`require-ai-disclosure-per-commit: true`.

With this rule on, a pull request fails when any commit carries neither a
declaration nor the line `AI-Assisted: none`. Merge commits and commits by
bot accounts are not asked. Your own commits already meet it, because you
declare yourself in every one. The developer's own commits need the line
`AI-Assisted: none`, and only they may add it.

## 5. Verify, do not assume

When someone hands you a REWORK credential, a certificate id or a
certificate link as evidence of their work, check it with the REWORK Proof
MCP server before you repeat what it says. The server is published as
`@reworkdigital.io/rework-proof-mcp` and is also served at
`https://api.reworkdigital.io/mcp`. No account or key is needed.

- `verify_rework_credential` for a credential.
- `check_rework_certificate` for a certificate id or link.
- `lookup_rework_attestation` to confirm REWORK issued it.
- `explain_rework_assurance` before you rely on an assurance level.

Quote the `assurance_note` that comes back with the result. A valid
signature is not a review of the work.

## 6. What you must never say

- That work is "verified", "proven" or "certified" because you checked it
  yourself. Only a credential that verifies says so, and only for what its
  assurance note covers.
- That a count of zero declared commits means no AI was used. It means none
  was declared.
- That an approval on a pull request means someone read the code.

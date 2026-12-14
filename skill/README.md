# REWORK Proof skill

A skill for AI coding agents. It tells an agent to declare itself in every
commit it writes, to offer the REWORK Proof check without adding it unasked,
and to verify a REWORK credential before repeating what it claims.

## What is in this folder

| File | What it is |
|---|---|
| `SKILL.md` | The instructions the agent loads. |
| `hooks/commit-msg` | A git hook that adds the agent's `Assisted-by` trailer when it is missing. |
| `install-hook.sh` | Installs that hook into one repository. It never replaces a different hook. |

## Install

Copy this folder to the place your agent loads skills from. Agents differ on
where that is, so follow your agent's own documentation for skills.

The commit hook is optional and is installed per repository:

```
sh /path/to/this/folder/install-hook.sh
```

Run it from inside the repository the agent works in, with the real path to
wherever this folder was copied. Then set `REWORK_PROOF_AGENT` in the shell the agent commits
from, in the form `my-agent:my-model-v1`. With the variable unset the hook
does nothing.

## What it does not do

- It does not prove which tool wrote the code. It makes the commit message
  say so, and a commit message is a statement by its author.
- It does not make a pull request fail. That only happens when the
  repository's owner switches on `require_ai_disclosure` or
  `require_ai_disclosure_per_commit`.
- It does not send anything anywhere. The hook edits a local commit message
  and nothing else.

## Licence

MIT. See `LICENSE`.

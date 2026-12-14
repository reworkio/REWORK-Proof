# Changelog

Changes to `@reworkdigital.io/rework-proof-mcp`. The source syncs to GitHub on
every merge; npm only gets a change when a new version is published, so
anything under **Unreleased** is on GitHub and not yet on npm.

When you publish, move the Unreleased entries under the new version and date,
and bump `version` in both `package.json` and `server.json` (npm never
republishes a version).

## Unreleased

Nothing yet.

## 1.6.1

- **Certificate work:** `check_rework_certificate` now says in its description
  that the result carries the work behind the certificate: each verified
  proof's title, description, type, links and skills. An assistant can answer
  questions about the work from the result, without opening the public page.

## 1.6.0

- **Build receipt:** the server now knows the `REWORKBuildReceipt` credential
  type, which records what the REWORK Proof App read about one merged pull
  request. `explain_rework_assurance` lists it, and
  `verify_rework_credential` describes it and says it carries no assurance
  level. `lookup_rework_attestation` no longer answers "not issued" for one:
  a Build receipt is signed afresh on every download, so no record of it is
  kept, and the answer now says so.

## 1.5.0

- **README:** the hosted-server section said "the same four tools". There are
  five since 1.4.0 added `check_rework_certificate`, so it now says "the same
  tools", with no number to go stale.
- **Package:** this changelog ships in the package from this version on.
- **Unknown tool:** in the 2026-07-28 protocol revision, a call for a tool this
  server does not have is now answered as a tool result (`isError: true`) that
  names the tools that exist, as the older revisions always did. It was a
  JSON-RPC error (-32602), which gives a model nothing to correct itself with.
  The message now lists the tools in every revision.

## 1.4.0

- Added `check_rework_certificate`: check a certificate from its ID or its
  link.

Versions before this changelog was started are described in the repository's
commit history, not here; the 1.4.0 entry above is not a complete list.

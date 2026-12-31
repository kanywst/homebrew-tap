# homebrew-tap

A [Homebrew](https://brew.sh) tap for the command-line tools of [kanywst](https://github.com/kanywst) and [dyokto](https://github.com/dyokto).

```bash
brew install kanywst/tap/prpr
```

## Tools

| Name | Description |
| ---- | ----------- |
| [`spiffe-compliance-checker`](https://github.com/dyokto/spiffe-compliance-checker) | Static MUST-clause compliance checker for SPIFFE artifacts |
| [`mcp-opa-authz`](https://github.com/dyokto/mcp-opa-authz) | Answer agent authorization questions with OPA Rego or an AuthZEN PDP |
| [`opa-authzen-plugin`](https://github.com/dyokto/opa-authzen-plugin) | OPA extended with the OpenID AuthZEN Authorization API 1.0 |
| [`wimsey`](https://github.com/dyokto/wimsey) | Issue, verify and inspect WIMSE workload identity credentials |
| [`wtfi2`](https://github.com/kanywst/wtfi2) | Shows where a network connection breaks: Wi-Fi, router, ISP or DNS |
| [`wtfi3`](https://github.com/kanywst/wtfi3) | **Deprecated** (2026-12-27, repository archived). Still installs, gets no updates. Visualize who talks to whom on a WiFi network you administer |
| [`y509`](https://github.com/dyokto/y509) | TUI for viewing and analyzing X.509 certificate chains |
| [`whosent`](https://github.com/dyokto/whosent) | **Deprecated** (2026-12-27, repository archived). Still installs, gets no updates. TUI for delegation chains: JWT token exchange (act), Biscuit, UCAN and macaroons |
| [`mustbreak`](https://github.com/dyokto/mustbreak) | Negative tests for OAuth, MCP authorization, ID-JAG and AuthZEN implementations |
| [`saysno`](https://github.com/dyokto/saysno) | Explains why AWS or Entra refused a federated OIDC token, check by check |
| [`laissez`](https://github.com/dyokto/laissez) | Egress credential broker for AI agents |
| [`agentroi`](https://github.com/kanywst/agentroi) | Compares your AI coding-agent subscriptions with what the same usage would cost on the API |
| [`brtc`](https://github.com/kanywst/brtc) | **Deprecated** (2026-12-27, repository archived). Still installs, gets no updates. Cost calculator for offline password brute-force attacks: time and USD per GPU profile |
| [`chonk`](https://github.com/kanywst/chonk) | **Deprecated** (2026-12-27, repository archived). Still installs, gets no updates. See what is eating your disk, why it exists, and the right way to get it back |
| [`howbad`](https://github.com/kanywst/howbad) | **Deprecated** (2026-12-27, repository archived). Still installs, gets no updates. If a coding agent on this machine got hijacked, how bad would it be? |
| [`kwangmyong`](https://github.com/kanywst/kwangmyong) | Find your own identity leaking from git repositories and GitHub |
| [`specstatus`](https://github.com/kanywst/specstatus) | Lists the AI coding specs (AI-DLC, OpenSpec, Spec Kit) waiting for your answer or approval |
| [`prpr`](https://github.com/kanywst/prpr) | Terminal dashboard for the open GitHub pull requests you can see |
| [`sweep`](https://github.com/kanywst/sweep) | **Deprecated** (2026-11-04, repository archived). Still installs, gets no updates. Find the dev servers you left running and sweep them away |
| [`rapg`](https://github.com/kanywst/rapg) | **Disabled** (repository archived on 2026-11-08). Can no longer be installed; existing installs keep working but get no updates |

`wtfi3` is built from source. Everything else, except `rapg`, installs a binary for macOS or Linux, on x86_64 or arm64.

## Verifying a release

| Tool | Checksums | Signature | SBOM |
| ---- | --------- | --------- | ---- |
| `agentroi`, `kwangmyong`, `spiffe-compliance-checker` | `checksums.txt` | `checksums.txt.sigstore.json` | SPDX, one per archive |
| `opa-authzen-plugin` | `checksums.txt` | `checksums.txt.sigstore.json` | SPDX, one per release |
| `wimsey` | `SHA256SUMS` | one `.sigstore.json` per file | SPDX, one per release |
| `wtfi2` | one `.sha256` per file | GitHub build attestation | CycloneDX (`wtfi2.cdx.xml`) |
| `wtfi3` | none | none | none |
| all others, except `rapg` | `<name>-<version>-checksums.txt` | `<name>-<version>-checksums.txt.sigstore.json` | SPDX, one per archive |

The `.sigstore.json` files are keyless [cosign](https://www.sigstore.dev/) signatures from the release workflow. For example, for `y509`:

```bash
TAG=v1.20.0
REPO=y509
OWNER=dyokto   # or kanywst, see the links in the table above
SUMS="${REPO}-${TAG#v}-checksums.txt"   # the file from the table
gh release download "$TAG" -R "$OWNER/$REPO" -p "${SUMS}*"

cosign verify-blob \
  --bundle "${SUMS}.sigstore.json" \
  --certificate-identity-regexp "^https://github.com/(kanywst|dyokto)/${REPO}/" \
  --certificate-oidc-issuer 'https://token.actions.githubusercontent.com' \
  "${SUMS}"
```

The regexp accepts both owners because some tools moved from `kanywst` to `dyokto`, and older releases were signed under the old name. Then check the archive you downloaded against `$SUMS` with `shasum -a 256 -c --ignore-missing`.

For `wtfi2`, use `gh attestation verify <file> --repo kanywst/wtfi2`.

## Updates

Each project's release workflow generates its file in `Formula/` or `Casks/` and commits it here when a `v*` tag is pushed, so a version bump made by hand is overwritten. The workflows use a fine-grained token with `contents: write` on this repository only. `wtfi3` has no such workflow, and `Formula/opa-authzen-plugin.rb` is still the hand-written one for v0.14.1.

## License

[MIT](LICENSE)

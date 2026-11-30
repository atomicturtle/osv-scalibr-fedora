# osv-scalibr — Fedora packaging (review tree)

Fedora/EPEL packaging for [OSV-SCALIBR](https://github.com/google/osv-scalibr).

This tree follows Fedora Go packaging guidelines with
[go-vendor-tools](https://fedora.gitlab.io/sigs/go/go-vendor-tools/) (same
pattern as `restic` / `hugo` / `gh`).

The Atomicorp multi-distro packaging lives separately in
`/home/sshinn/src/osv-scalibr/`.

## Review notes

- **FAS:** `atomicrocketturtle`
- **Sponsorship:** not yet in `packager` → block `FE-NEEDSPONSOR` on the review
- **Version:** 0.5.4
- **Patch0:** [PR #2686](https://github.com/google/osv-scalibr/pull/2686) —
  Rocky Linux major-version OSV ecosystem mapping (temporary until upstream merges)
- **Binary:** `/usr/bin/scalibr` only (no `plugger` / `secureprotocol` linters)

## Build

```bash
sudo dnf install -y go-vendor-tools go-rpm-macros golang gcc git \
  rpm-build spectool fedora-review rpmautospec-rpm-macros

make srpm
make rpm
make fedora-review   # optional local check
```

## Package review Bugzilla fields

- Product: Fedora
- Component: Package Review
- Blocks: FE-NEEDSPONSOR
- Spec URL: *(host `osv-scalibr.spec` publicly)*
- SRPM URL: *(host the `.src.rpm` publicly)*
- FAS: atomicrocketturtle

# Compliance Statement

**English** | [中文](COMPLIANCE.md)

## 1. Licensing

- **Kernel patch set, build config, boot image**: GPL-2.0 (see [LICENSE](LICENSE))
- **KernelSU-Next (kernel side)**: GPL-2.0 (patches retain upstream attribution and license notices)
- **Boeffla wakelock blocker**: GPL-2.0 (ported from andip71 v1.1.0; original notices kept in file headers)
- **KernelSU-Next manager APK**: GPL-3.0, **distributed separately** — not included in this repository or Releases. If you obtain and redistribute it from upstream, its GPL-3.0 terms apply (provide source, keep license text).

## 2. History (recorded as-is)

- v1.x distributions included the SUSFS family (GPL-3.0) statically merged with a GPL-2.0-only kernel base. This **had a license compatibility dispute** (mainstream view: GPL-3.0 is incompatible with GPL-2.0-only). It was handled at the time by full disclosure and no license-downgrade claims.
- From v2.x onward, **all SUSFS-family components have been removed**; distributed components are GPL-2.0-family only. The disputed components are no longer distributed with this project. Historical v1.x tags remain as-is to preserve the record.

## 3. Obligations

1. **Source availability**: this repository provides the exact base commit, all patches, build config and build script to fully reproduce the boot image; plus a three-year §3(b) source offer (see README).
2. **License text**: GPL-2.0 full text ships with the repository ([LICENSE](LICENSE)).
3. **Attribution preserved**: all ported files keep upstream authorship and license notices; no upstream copyright information has been removed.
4. **No additional restrictions**: the documentation in this repository does not limit GPL rights.

## 4. Distribution boundary

- No Xiaomi/Qualcomm proprietary firmware or partitions; no unauthorized vendor files are redistributed. Complete systems are linked to official sources only.
- Bundled install packages (e.g. containing the upstream original APK) ship with that component's full license text and a source offer.

**Consistency commitment**: this statement stays consistent with README and THIRD_PARTY; when the artifacts change, all three are updated together.

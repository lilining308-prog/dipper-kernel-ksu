# Compliance Review Report

[中文](COMPLIANCE_REVIEW.md) | **English**

**Project**: dipper-kernel-ksu (Mi 8 dipper / Halcyon 17 kernel-level root patch set + boot image)
**Review method**: five rounds of independent third-party AI cross-review + author's item-by-item verification and fixes
**Closing date**: 2026-12-27
**Final verdict**: **for personal use / learning and research — compliant and usable**; commercial or enterprise adoption — not recommended (reasons under "Inherent properties")

---

## 1. Five-round fix log

| Round | Issues found | Fix action | Key commit | Status |
|---|---|---|---|---|
| 1 | (1) License downgrade mislabel (upstream GPL-3.0 kernel code published as GPL-2.0) (2) Source availability not rigorous (no base commit; build.sh hardcoded paths) | Switched to layered licensing, honestly labeled (no downgrade); added exact base commit; build.sh switched to relative paths | — | ✅ closed |
| 2 | (1) New-file count written as 92 (actually 65) (2) Wrong SPDX filename (manager_observer.h was a grep mismatch) (3) §3(b) offer lacked the three-year term (4) tag v1.0 source archive still on the old downgrade version | Numbers/filenames corrected per verification; standard three-year wording added; v1.0 rebuilt to the latest commit | 761958d (GitHub) / 74e64421 (Gitee) | ✅ closed |
| 3 | Item 4's wording "SPDX only in GPL-2.0 family" was misleading | Reworded to "the 2 explicit SPDX files are both GPL-2.0 family, the rest header-less files follow upstream GPL-3.0, consistent with item 3" | commit before 6f4fa4ab | ✅ closed |
| 4 | Release notes were claimed to lack the §3(b) offer; on re-check the live text already contained it, records differed between the two sides. To remove ambiguity the wording was still upgraded per review suggestion: direct Issues link added, all five elements complete (three years, any third party, entry point, cost limitation, exact commit) | Release body (not git) | ✅ closed |
| 5 | All items passed; the reviewer independently downloaded and dissected the binary for evidence | No fixes needed | — | ✅ **closed** |

## 2. Final verification points (including independent reviewer evidence)

| Verification item | Result |
|---|---|
| License layering (original GPL-2.0 / KSU kernel-side GPL-2.0 / SUSFS GPL-3.0, no downgrade) | ✅ passed |
| Upstream facts (65 new files, 2 explicit SPDX: pkg_observer.c GPL-2.0, min-tool-version.sh GPL-2.0-only) | ✅ matches both sides' measurements |
| Exact base commit `2b66b1447c467c764a62fb555ad73f460d03d4a2` (lineage-23.2 HEAD) | ✅ clickable for verification |
| GPL-2.0 §3(b) written offer (at least three years, shipped with binary, direct Issues link) | ✅ Release body on both platforms |
| Tags point correctly and never move after release (future versions will be v1.1+) | ✅ |
| No malicious code / no privacy leaks / no AGPL mixed in (full scan of 21 patches, 0 AGPL hits) | ✅ |
| Binary matches source | ✅ SHA-256 `cf4ec8e8…781d6d9` matches the statement; cmdline fully corresponds to `configs/original-cmdline.txt`; 280 KSU markers / 147 SUSFS-family markers inside the kernel |
| **Build-to-source chain proof** | ✅ kernel version string `…g5ae9decff464` matches patch 0021's source commit `5ae9decff464…` character for character — this boot.img is indeed the product of applying this patch set |

## 3. Maintenance baseline (check only these three on future updates)

| Check item | Baseline value | Meaning of change |
|---|---|---|
| Tag pointer | v1.0 → 761958d (GH) / 74e64421 (GT) | New release exists (issue a new tag, **never move old tags**) |
| `patches/` total bytes | 559,454 (21 patches) | Code changed; re-review required |
| Release offer | contains direct Issues link + "at least three years" | Compliance floor changed |

## 4. Inherent properties (unchanged by documentation improvements, not solvable by this repo)

1. **SUSFS anti-detection capability** (hiding kallsyms / spoofing uname / hiding mounts) is dual-use: personal privacy protection naturally conflicts with enterprise security review, so **enterprise/commercial adoption is never recommended**;
2. **Upstream license conflict**: the compatibility question between susfs4ksu (GPL-3.0) statically linked into a GPL-2.0-only kernel base is upstream pre-existing (the KSU kernel-side code is itself GPL-2.0 and has no such conflict); this repository labels it honestly and makes no downgrade claim;
3. **Not reproducible builds**: the level achieved is "feature self-consistent + provable build-to-source chain", but not byte-for-byte reproducible — the common state of community kernels.

## 5. Usage floor line (practical)

Back up the stock boot.img first (hash-verified) → read-back verify after flashing → do not install on a machine used for online banking or company accounts. For learning and research only; a bricked device is your own responsibility.

---
*This report is a compliance audit evidence document, kept long-term by convention.*

## 6. Additional fixes (2026-12-27, review round six)

(1) Corrected the susfs upstream source attribution: the kernel patches come from [gitlab.com/simonpunk/susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu) (GPL-3.0, verified from the LICENSE text), clearly distinguished from the AGPL-3.0 userspace module sidex15/susfs4ksu-module which is neither built in nor distributed.
(2) Added license compatibility risk disclosure: the README license section now states explicitly that statically combining GPL-3.0 patches into a GPL-2.0-only base has a community compatibility dispute; the project is provided for personal learning/research and warns (as a warning, not an added restriction, per the GPL no-further-restrictions clause) that downstream commercial redistribution may trigger license-compatibility issues, and declares it does not guarantee the combined distribution is legally uncontested.
(3) The merged full-ROM package (containing proprietary Xiaomi/Qualcomm firmware) was taken offline because there is no authorization for public redistribution; it is kept for personal use only. Publicly we only ship the 32M one-click package, containing the self-compiled boot.img and the unmodified upstream APK, with no vendor partitions.

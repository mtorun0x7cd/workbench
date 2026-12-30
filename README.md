<!--
SPDX-FileCopyrightText: 2026 Mert Torun
SPDX-License-Identifier: MIT
-->

# Workbench

A sandbox for trying out GitHub Actions workflows and pull requests, kept apart from the repositories of my published work. Those repositories are records, and every commit stays in their history; here a failed attempt costs nothing.

[![License: MIT](https://img.shields.io/badge/License-MIT-1D4ED8?style=flat)](LICENSE)

## How it is used

An experiment usually starts as an issue and is carried out in a pull request; one about the repository's discussions takes place there. My pull requests are merged without review; a collaborator takes part where an experiment needs a second account. What holds here is then carried over. Others may open issues and pull requests as well.

## Experiments

| Issue | Pull request | Date | What was tried | Result | Carried to the published works |
| --- | --- | --- | --- | --- | --- |
| [#1](https://github.com/mtorun0x7cd/workbench/issues/1) | [#2](https://github.com/mtorun0x7cd/workbench/pull/2) | 2026-10-09 | A Markdown lint and a secret scan on every pull request and every push to `main` | Both checks passed ([runs](https://github.com/mtorun0x7cd/workbench/pull/2/checks)). They were not required checks, so the merge at 16:41:11 UTC did not wait for the Markdown lint, which finished at 16:41:18 UTC; the secret scan had finished at 16:41:10 UTC. | Yes. The works run the same two checks. |
| [#3](https://github.com/mtorun0x7cd/workbench/issues/3) | [#4](https://github.com/mtorun0x7cd/workbench/pull/4) | 2026-10-12 | A review requested from a collaborator and still outstanding when the pull request is merged | Both checks passed ([runs](https://github.com/mtorun0x7cd/workbench/pull/4/checks)), the secret scan at 13:52:27 UTC and the Markdown lint at 13:52:32 UTC. The review had been requested at 13:52:12 UTC and was still outstanding at the merge at 13:52:39 UTC. The profile showed YOLO at the first look afterwards, at 13:53:00 UTC. [#2](https://github.com/mtorun0x7cd/workbench/pull/2) was merged without a requested review and had not earned YOLO 68 hours later. | No; it concerns the profile, not the works. |
| [#5](https://github.com/mtorun0x7cd/workbench/discussions/5), [#6](https://github.com/mtorun0x7cd/workbench/discussions/6) | none | 2026-10-14 | Two questions a collaborator asked in the repository's discussions, answered there | The answers were posted at 14:48:16 and 14:48:29 UTC and marked as the answers by the collaborator at 15:09:26 and 15:09:45 UTC. The profile showed Galaxy Brain at 15:30:31 UTC. | No; it concerns the profile, not the works. |
| [#10](https://github.com/mtorun0x7cd/workbench/issues/10) | [#11](https://github.com/mtorun0x7cd/workbench/pull/11) | 2026-10-23 | A squash merge of one co-authored commit, the co-author named in the issue; a public example earned Pair Extraordinaire this way | Both checks passed and the squash merge was made at 04:34:11 UTC; GitHub credited the commit to both accounts. The profile had not earned Pair Extraordinaire at 15:32 UTC on 2026-10-24, 35 hours later. [#7](https://github.com/mtorun0x7cd/workbench/pull/7) had one commit with a collaborator as co-author, was merged with a merge commit on 2026-10-15 and had earned Pair Extraordinaire on neither profile by 2026-10-23. | No; it concerns the profile, not the works. |
| [#12](https://github.com/mtorun0x7cd/workbench/issues/12) | [#13](https://github.com/mtorun0x7cd/workbench/pull/13) | 2026-10-24 | Two co-authored commits merged with a merge commit, the co-author named in the issue; the author of a public example with this setup holds Pair Extraordinaire | Merged at 15:37:08 UTC. The profile showed Pair Extraordinaire, unlocked for this pull request at 20:12:21 UTC on 2026-10-31, seven days after the merge. | No; it concerns the profile, not the works. |

An experiment enters the table once it has a result.

## Checks

Every pull request and every push to `main` runs two checks, and both can also be started by hand from the Actions tab:

- Markdown lint, with markdownlint-cli2 and the rules of [`.markdownlint.jsonc`](.markdownlint.jsonc);
- a secret scan of the whole history, with gitleaks and the rules of [`.gitleaks.toml`](.gitleaks.toml).

The action is pinned to a full commit SHA, markdownlint-cli2 to a version, and gitleaks to a version and its SHA-256. Each job stops after ten minutes. A newer run on the same pull request cancels the older one. On `main` a run that has started is not cancelled; the run of a later push waits for it.

## Run the checks locally

The two commands the checks run:

```sh
npx --yes markdownlint-cli2@0.25.0 "**/*.md"
gitleaks git --redact --config .gitleaks.toml \
    --log-opts='--full-history --all --diff-merges=first-parent' .
```

The hook in `.githooks/pre-commit` scans the staged changes with gitleaks. Where gitleaks is not installed, it refuses the commit; `ALLOW_MISSING_GITLEAKS=1` lets a single commit pass unscanned.

## Achievements

Working this way also earns some of GitHub's profile achievements, such as Quickdraw for closing an issue within five minutes of opening it, and YOLO for merging a pull request without a review. Here a merge with no review requested did not earn YOLO, and one with a requested review still outstanding did ([#3](https://github.com/mtorun0x7cd/workbench/issues/3)). The achievements are not why this repository exists; an issue or pull request that earns one says so.

## Contents

| Path | Content |
| --- | --- |
| `.github/workflows/` | the two checks, `docs.yml` and `secret-scan.yml` |
| `.github/FUNDING.yml` | the sponsor links of the account; inactive here, because the Sponsor button is turned off for this repository |
| `.github/dependabot.yml` | the monthly Dependabot updates of the pinned actions |
| `.githooks/pre-commit` | a secret scan of the staged changes with gitleaks; enable it in a clone with `git config core.hooksPath .githooks` |
| `docs/social/` | the social card, and `render.sh`, which renders it with rsvg-convert |
| `.editorconfig` | character set, line endings and indentation for editors |
| `.gitattributes` | line endings and binary files for Git |
| `.gitignore` | editor and operating system files that Git leaves out |
| `.gitleaks.toml` | the rules of the secret scan |
| `.markdownlint.jsonc` | the rules of the Markdown lint |
| [`FAQ.md`](FAQ.md) | two questions from the discussions, with their answers |
| [`LICENSE`](LICENSE) | the MIT License |
| `LICENSES/`, `REUSE.toml` | the licence texts in the form REUSE 3.3 expects, and the licence of the picture of the social card, which has no room for an SPDX comment |
| [`SECURITY.md`](SECURITY.md) | how to report a security problem |
| `cliff.toml` | the release notes from the commit history, built with git-cliff |

## License

[MIT](LICENSE). The lettering mtorun0x7cd on the social card is not covered by the MIT License; [its own terms](LICENSES/LicenseRef-mtorun0x7cd-lettering.txt) apply.

## Contact

The [Contact](https://mtorun0x7cd.com/contact) page of my website says how to reach me.

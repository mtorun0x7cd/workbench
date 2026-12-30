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

| What was tried | Result | Carried over |
| --- | --- | --- |
| A Markdown lint and a secret scan on every pull request and every push to `main` (2026-10-09, [#1](https://github.com/mtorun0x7cd/workbench/issues/1), [#2](https://github.com/mtorun0x7cd/workbench/pull/2)) | Both checks passed ([runs](https://github.com/mtorun0x7cd/workbench/pull/2/checks)). They were not required checks, so the merge did not wait for the Markdown lint, which finished seven seconds after it. | Yes. The works run the same two checks. |
| A secret that only a merge commit brings (2026-12-30, in a local copy) | By default, gitleaks 8.30.1 did not find it, because it reads no merge commit. With the options that the [secret scan](.github/workflows/secret-scan.yml) now passes, it did. | Not yet. |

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

Working this way also earns some of GitHub's profile achievements, such as Quickdraw for closing an issue within five minutes of opening it. The achievements are not why this repository exists; an issue or pull request that earns one says so. What earned one here, and what did not:

- **YOLO**, for merging a pull request without a review: a merge with a requested review still outstanding earned it on 2026-10-12 ([#3](https://github.com/mtorun0x7cd/workbench/issues/3), [#4](https://github.com/mtorun0x7cd/workbench/pull/4)); one with no review requested ([#2](https://github.com/mtorun0x7cd/workbench/pull/2)) had not earned it 68 hours later.
- **Galaxy Brain**, for answers in the discussions: two answers earned it on 2026-10-14, once the collaborator who had asked marked them ([#5](https://github.com/mtorun0x7cd/workbench/discussions/5), [#6](https://github.com/mtorun0x7cd/workbench/discussions/6)).
- **Pair Extraordinaire**, for co-authored commits: two of them, merged with a merge commit on 2026-10-24, earned it seven days later ([#12](https://github.com/mtorun0x7cd/workbench/issues/12), [#13](https://github.com/mtorun0x7cd/workbench/pull/13)); one alone had not earned it by then, whether squash-merged ([#10](https://github.com/mtorun0x7cd/workbench/issues/10), [#11](https://github.com/mtorun0x7cd/workbench/pull/11)) or merged with a merge commit ([#7](https://github.com/mtorun0x7cd/workbench/pull/7)).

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
| `LICENSES/`, `REUSE.toml` | the license texts in the form REUSE 3.3 expects, and the license of the picture of the social card, which has no room for an SPDX comment |
| [`SECURITY.md`](SECURITY.md) | how to report a security problem |
| `cliff.toml` | the release notes from the commit history, built with git-cliff |

## License

[MIT](LICENSE). The lettering mtorun0x7cd on the social card is not covered by the MIT License; [its own terms](LICENSES/LicenseRef-mtorun0x7cd-lettering.txt) apply.

## Contact

The [Contact](https://mtorun0x7cd.com/contact) page of my website says how to reach me.

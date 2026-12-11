<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!--
README template. Global rules: see ~/Code/AGENTS.md and ~/Code/REPO-STANDARD.md.
Releases adhere strictly to https://github.com/sebastienrousseau/passmcp/releases/tag/v0.0.5
Every image (logo, demo) uses an absolute https URL so it renders on PyPI,
crates.io, npm and other registries, which do not resolve relative paths.
-->

<p align="center">
  <img src="https://cloudcdn.pro/pain001/v1/logos/pain001.svg" alt="pain001-loader-xlsx logo" width="128" />
</p>

<h1 align="center">pain001-loader-xlsx</h1>

<p align="center">
  Load Excel payment records through the pain001 plugin contract.
</p>

<p align="center">
  <a href="https://github.com/sebastienrousseau/pain001-loader-xlsx/actions"><img src="https://img.shields.io/github/actions/workflow/status/sebastienrousseau/pain001-loader-xlsx/ci.yml?style=for-the-badge&logo=github" alt="Build" height="28" /></a>
  <a href="https://pypi.org/project/pain001-loader-xlsx/"><img src="https://img.shields.io/pypi/v/pain001-loader-xlsx?style=for-the-badge&color=fc8d62&logo=python" alt="Registry" height="28" /></a>
  <a href="https://sebastienrousseau.com/pain001-loader-xlsx/api.html"><img src="https://img.shields.io/badge/docs-manual-blue?style=for-the-badge&labelColor=555555&logo=readthedocs" alt="Docs" height="28" /></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/sebastienrousseau/pain001-loader-xlsx"><img src="https://img.shields.io/ossf-scorecard/github.com/sebastienrousseau/pain001-loader-xlsx?style=for-the-badge&label=OpenSSF%20Scorecard&logo=openssf" alt="OpenSSF Scorecard" height="28" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0%20OR%20MIT-blue.svg?style=for-the-badge" alt="License: Apache-2.0 OR MIT" height="28" /></a>
  <a href="https://github.com/sebastienrousseau/pain001-loader-xlsx/blob/main/docs/POLICIES.md"><img src="https://img.shields.io/badge/Python-3.11%2B-93450a.svg?style=for-the-badge&logo=python" alt="Python 3.11 or newer" height="28" /></a>
</p>

<p align="center">
  <img src="https://cloudcdn.pro/pain001-loader-xlsx/v1/images/demo-0.0.97.gif" alt="pain001-loader-xlsx demo: examples/01_load_xlsx.py loads two payment rows from a workbook it writes, then examples/02_iban_safety_guard.py shows a numeric IBAN cell refused with Excel's Text-format guidance" width="100%" />
</p>

---

## Contents

**Getting started**

- [Install](#install): PyPI and source
- [Requirements](#requirements): toolchain floor, platforms
- [Quick Start](#quick-start): use the installed companion

**The pain001-loader-xlsx ecosystem**

- [The pain001-loader-xlsx ecosystem](#the-pain001-loader-xlsx-ecosystem): core and this companion

**Library reference**

- [Capabilities at a glance](#capabilities-at-a-glance): the current surface by theme
- [Ecosystem comparison](#ecosystem-comparison): short matrix; full table at [`docs/COMPARISON.md`](docs/COMPARISON.md)
- [Benchmarks](#benchmarks): headline numbers; full table at [`docs/BENCHMARKS.md`](docs/BENCHMARKS.md)
- [Features](#features): module-level capability list
- [Configuration](#configuration): core options
- [Examples](#examples): runnable example index

**Operational**

- [When not to use pain001-loader-xlsx](#when-not-to-use-pain001-loader-xlsx): limitations
- [Development](#development): make targets, fuzzing, CI
- [Security](#security): guarantees and compliance
- [Documentation](#documentation): all reference docs
- [Stability guarantees](#stability-guarantees): SemVer axis, output stability, minimum toolchain discipline
- [License](#license)

---

## Install

### As a Python library

```bash
python -m pip install pain001-loader-xlsx
```

> **Latest release: v0.0.97**: released in lockstep with the pain001
> suite, for Python 3.11+; the loader is unchanged and requires
> `pain001 >= 0.0.97`. See [CHANGELOG.md](CHANGELOG.md).

Published packages and development checkouts are distinct. Test unreleased
changes on this companion's development branches against the matching core
branch. Versions track core 0.0.x releases.

Because this package is a pure-Python entry-point plugin with no CLI binary,
standalone static (`musl`) binaries, shell completions, manpage files and
container runtime images are not applicable. Downstream packagers can stage
documentation and licences via `make DESTDIR=/tmp/stage install`; Repology
tracking status and distro packaging guidance live in
[`docs/packaging.md`](docs/packaging.md).

---

## Requirements

Python 3.11 or newer, tested in CI on 3.11, 3.12, 3.13 and 3.14 on Linux and
macOS. See [toolchain policy](docs/POLICIES.md); no distro-system-Python claim
is made.

| Axis | Minimum toolchain policy |
| :--- | :--- |
| Python floor | `>= 3.11` (matches the `pain001` suite minimum toolchain) |
| CI matrix | CPython 3.11, 3.12, 3.13 and 3.14 on Linux (`ubuntu-latest`) and macOS (`macos-latest`) |
| Floor raise rule | Raised only when an upstream Python minor reaches end-of-life or a security fix requires it, recorded in [`docs/POLICIES.md`](docs/POLICIES.md) and `CHANGELOG.md` |

---

## Quick Start

```bash
pain001 plugins list --kind loader --format json
pain001 -t pain.001.001.03 -d payments.xlsx -o output
```

Supply `payments.xlsx` with core template column names; [examples/](examples/)
creates synthetic workbooks. `-o` specifies an output directory, not a filename.

---

## The pain001-loader-xlsx ecosystem

This independently installed companion delegates payment behavior to core.
Coordinated versioning does not imply branch changes have been released.

| Component | Purpose | Use case |
| :--- | :--- | :--- |
| [pain001](https://github.com/sebastienrousseau/pain001) | Generation and validation | Shared contracts and XML engine |

---

## Capabilities at a glance

| Area | Capability | Status |
| :--- | :--- | :--- |
| Integration | Excel loading and streaming | Test-gated companion package |

---

## Ecosystem comparison

This matrix describes the repository's scope, not an independently benchmarked
comparison with competitors.

| Project | Generate payment XML | Real settlement | Synthetic bank replies |
| :--- | :---: | :---: | :---: |
| **pain001-loader-xlsx** | Delegates to core | No | Not a bank service |

See [`docs/COMPARISON.md`](docs/COMPARISON.md) for the evidence and complete matrix.

---

## Benchmarks

CI smoke-runs benchmarks. No hardware-independent throughput or latency promise
is made; use the generated run report for measurements.

| Scenario | Result | Environment |
| :--- | ---: | :--- |
| Adapter operations | Run-specific | Python, hardware and dependency versions recorded per run |

See [`docs/BENCHMARKS.md`](docs/BENCHMARKS.md) for methodology and full results.

---

## Features

`XlsxLoader` implements `AbstractLoader` via the `pain001.loaders` entry point.
It reads `.xlsx`/`.xlsm`, first sheet only, row 1 as headers. Read-only, data-only
openpyxl access returns cached formula values, which can be stale or absent;
no formulas or macros are evaluated.

Numeric IBAN cells are rejected with column-specific Text-format guidance.
Text-valued IBAN cells are accepted even with General formatting. Excel date,
time and datetime objects are rejected; use ISO-8601 text. Formatting a damaged
identifier as Text cannot restore lost digits: recover the source value.
Text cells carry what Excel displays: OOXML `_xHHHH_` escapes such as
`_x000D_` are decoded, and a character XML cannot carry is refused with its
column, row and code point. Streaming yields bounded chunks and workbooks
close on errors.

---

## Configuration

Install alongside core for extension dispatch. `XlsxLoader.load(path)` returns
`LoaderResult`; `load_streaming(path, chunk_size)` yields chunks. Refer to
core's generated CLI help for generation flags.

---

## Examples

Each script builds a synthetic workbook in a temporary directory, checks
its own output and exits 0; `tests/test_examples.py` runs every one in CI.

| Example | Shows |
| :--- | :--- |
| [`01_load_xlsx.py`](examples/01_load_xlsx.py) | Load a two-row workbook through `XlsxLoader` and read `LoaderResult.rows` |
| [`02_iban_safety_guard.py`](examples/02_iban_safety_guard.py) | A numeric IBAN cell refused with Excel's Text-format guidance |

See [examples/README.md](examples/README.md) for how to run them.

---

## When not to use pain001-loader-xlsx

No legacy `.xls`, multi-sheet merging, formula evaluation or identifier repair.
Convert legacy files explicitly and preserve account values as text at source.
This is a payment-record adapter, not a general spreadsheet engine.

---

## Development

```bash
make install
make check
python scripts/render_readme.py --check
python benches/bench_load_xlsx.py --quick
```

Coverage is gated at 100% line and branch. CI installs only hash-pinned
`requirements/*.txt` (`make pip-compile` regenerates them), audits each with
`pip-audit`, holds every function to the complexity ceilings, and fuzzes text
cells with Atheris. See [CONTRIBUTING.md](CONTRIBUTING.md) and
[DEVELOPMENT.md](DEVELOPMENT.md). README is generated from the canonical
layout and `docs/readme-values.json`; CI rejects drift.

---

## Security

Read-only workbook loading does not run macros or evaluate formulas. Numeric
IBAN, temporal-cell and control-character guards reject known spreadsheet
coercions. Loading a
workbook does not prove its accounts, amounts or bank rules are correct.
The project holds the
[OpenSSF Best Practices passing badge](https://www.bestpractices.dev/projects/15787).

Report vulnerabilities according to [`SECURITY.md`](SECURITY.md).

---

## Documentation

[What is pain.001?](https://pain001.com/pain-001/) · [User manual](https://sebastienrousseau.com/pain001-loader-xlsx/) · [API reference](https://sebastienrousseau.com/pain001-loader-xlsx/api.html) ·
[Developer guide](DEVELOPMENT.md) ·
[Family map](https://github.com/sebastienrousseau/pain001#the-pain001-ecosystem) ·
[Implementation plan](https://github.com/sebastienrousseau/pain001/blob/main/docs/IMPLEMENTATION-PLAN.md) ·
[Migration guide](docs/MIGRATION.md) · [Packaging](docs/packaging.md)

---

## Stability guarantees

Versions advance in coordinated `0.0.1` steps with core. The maintainer opens
releases. Contract and output changes need
compatibility review. No stronger platform or stability guarantee is implied.

---

## License

Dual-licensed under [Apache-2.0](LICENSE-APACHE) OR [MIT](LICENSE-MIT), at your
option. See [LICENSE](LICENSE). Dependencies retain their own licences.

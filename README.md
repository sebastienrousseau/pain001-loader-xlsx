<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->

<p align="center">
  <img src="https://cloudcdn.pro/pain001-loader-xlsx/v1/logos/pain001-loader-xlsx.svg" alt="pain001-loader-xlsx logo" width="128" />
</p>

<h1 align="center">pain001-loader-xlsx</h1>

<p align="center">
  Load Excel payment records through the pain001 plugin contract.
</p>

<p align="center">
  <a href="https://github.com/sebastienrousseau/pain001-loader-xlsx/actions"><img src="https://img.shields.io/github/actions/workflow/status/sebastienrousseau/pain001-loader-xlsx/ci.yml?style=for-the-badge&logo=github" alt="Build" height="28" /></a>
  <a href="https://pypi.org/project/pain001-loader-xlsx/"><img src="https://img.shields.io/pypi/v/pain001-loader-xlsx?style=for-the-badge&color=fc8d62&logo=python" alt="Registry" height="28" /></a>
  <a href="https://sebastienrousseau.com/pain001-loader-xlsx/"><img src="https://img.shields.io/badge/docs-manual-blue?style=for-the-badge&labelColor=555555&logo=readthedocs" alt="Docs" height="28" /></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/sebastienrousseau/pain001-loader-xlsx"><img src="https://img.shields.io/ossf-scorecard/github.com/sebastienrousseau/pain001-loader-xlsx?style=for-the-badge&label=OpenSSF%20Scorecard&logo=openssf" alt="OpenSSF Scorecard" height="28" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0%20OR%20MIT-blue.svg?style=for-the-badge" alt="License: Apache-2.0 OR MIT" height="28" /></a>
  <a href="https://github.com/sebastienrousseau/pain001-loader-xlsx/blob/main/docs/POLICIES.md"><img src="https://img.shields.io/badge/Python-3.11%2B-93450a.svg?style=for-the-badge&logo=python" alt="Python 3.11 or newer" height="28" /></a>
</p>

<p align="center">
  <img src="https://cloudcdn.pro/pain001-loader-xlsx/v1/images/demo-0.0.98.gif" alt="pain001-loader-xlsx demo: examples/01_load_xlsx.py loads two payment rows from a workbook it writes, then examples/02_iban_safety_guard.py shows a numeric IBAN cell refused with Excel's Text-format guidance" width="100%" />
</p>

---

## Contents

**Getting started**

- [Install](#install): PyPI and source
- [Requirements](#requirements): toolchain floor, platforms
- [Quick Start](#quick-start): use the installed companion

**The pain001-loader-xlsx ecosystem**

- [The pain001-loader-xlsx ecosystem](#the-pain001-loader-xlsx-ecosystem): the fourteen pain001 suite repositories and what each is for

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

> **Latest release: v0.0.98**: released in lockstep with the pain001
> suite, for Python 3.11+; the loader is unchanged and pre-tag CI keeps
> `pain001 >= 0.0.97` until core 0.0.98 publishes to PyPI. See [CHANGELOG.md](CHANGELOG.md).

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

`pain001-loader-xlsx` is one of the fourteen repositories of the `pain001` suite.
Every member ships the same version, core first, and delegates ISO 20022
validation and XML generation to `pain001`.

| Component | Purpose | Use case |
| :--- | :--- | :--- |
| [`pain001`](https://github.com/sebastienrousseau/pain001) | Generation, validation, CLI and REST | Payment-file pipelines and shared contracts |
| [`pain001-mcp`](https://github.com/sebastienrousseau/pain001-mcp) | Model Context Protocol server | Agent tools for payment data |
| [`pain001-lsp`](https://github.com/sebastienrousseau/pain001-lsp) | Language Server Protocol server | Editor diagnostics for payment data |
| [`pain001-loader-mt101`](https://github.com/sebastienrousseau/pain001-loader-mt101) | SWIFT MT101 loader plugin | Convert supported MT101 inputs |
| **[`pain001-loader-xlsx`](https://github.com/sebastienrousseau/pain001-loader-xlsx)** | Excel loader plugin | Read `.xlsx` and `.xlsm` payment inputs (this package) |
| [`pain001-mockbank`](https://github.com/sebastienrousseau/pain001-mockbank) | Synthetic SFTP bank-response test service | Generate pain.002 replies in integration tests |
| [`pain001-plugin-template`](https://github.com/sebastienrousseau/pain001-plugin-template) | Cookiecutter plugin scaffold | Develop an external loader or validator |
| [`pain001-fast`](https://github.com/sebastienrousseau/pain001-fast) | Experimental native validation extension | Optional IBAN, BIC and character-set helpers |
| [`pain001.com`](https://github.com/sebastienrousseau/pain001.github.io) | Website and browser demo | Browse documentation and try the library |
| [`pain001-sdk-go`](https://github.com/sebastienrousseau/pain001-sdk-go) | Go client for the REST API, tested with the conformance kit | Call the REST API from Go services |
| [`pain001-sdk-java`](https://github.com/sebastienrousseau/pain001-sdk-java) | Java client for the REST API, tested with the conformance kit | Call the REST API from JVM applications |
| [`pain001-sdk-rust`](https://github.com/sebastienrousseau/pain001-sdk-rust) | Rust client for the REST API, tested with the conformance kit | Call the REST API from Rust programs |
| [`pain001-sdk-dotnet`](https://github.com/sebastienrousseau/pain001-sdk-dotnet) | .NET client for the REST API, tested with the conformance kit | Call the REST API from .NET applications |
| [`pain001-sdk-cpp`](https://github.com/sebastienrousseau/pain001-sdk-cpp) | C++ client for the REST API, tested with the conformance kit | Call the REST API from C++ programs |

---

## Capabilities at a glance

| Area | Capability | Status |
| :--- | :--- | :--- |
| Streaming ingestion | Read-only, data-only `openpyxl` workbook streaming via `load_streaming(path, chunk_size)` with bounded chunk memory and guaranteed workbook cleanup | Supported |
| Auto-discovery | `pain001.loaders` entry-point registration dispatching `.xlsx` and `.xlsm` files automatically in `pain001` | Supported |
| Typed cell coercion | Exact `Decimal` precision recovered from `number_format`, OOXML `_xHHHH_` escape decoding, and ISO-8601 date text enforcement (Excel temporal and numeric-IBAN cells refused) | Supported |
| Sheet selection | Deterministic first-sheet (`sheetnames[0]`) ingestion; arbitrary sheet selection by name or index is not mapped (one sheet, one batch by design) | First sheet only |
| DoS & safety guardrails | Macro-free read-only OOXML streaming, XML 1.0 illegal control-character refusal, and upstream `pain001` path, archive-expansion (zip-bomb) and cell-budget validation | Supported (core + loader) |
| Row-to-mapping iterator | Deterministic row-to-dictionary iterator mapping row 1 headers to CSV-equivalent string values | Supported |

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

- **Entry-point auto-discovery**: implements `pain001.plugins.AbstractLoader` via the `pain001.loaders` entry point so `pain001` dispatches `.xlsx` and `.xlsm` paths automatically.
- **Streaming `openpyxl` read-only ingestion**: opens workbooks with `read_only=True, data_only=True` (cached formula values only; no formula engine or VBA macros executed), yields fixed-size `LoaderResult` chunks from `load_streaming(path, chunk_size)`, and closes the workbook handle on exit or error.
- **Numeric-IBAN corruption guard**: refuses any row where `debtor_account_IBAN`, `creditor_account_IBAN` or `charge_account_IBAN` is typed as an Excel number (which silently strips leading zeros), naming the column and Excel `Text`-format fix; text-valued IBAN cells pass even under General formatting.
- **Epoch-safe ISO-8601 date enforcement**: refuses Excel `date`, `time`, `datetime` and `timedelta` objects rather than guessing between the 1900 and 1904 workbook epochs; payment dates must be written as ISO-8601 (`YYYY-MM-DD`) text.
- **Exact decimal and OOXML escape coercion**: recovers pinned decimal places from `number_format` via `decimal.Decimal` (`ROUND_HALF_UP`), decodes ECMA-376 `_xHHHH_` escapes such as `_x000D_` into displayed text, and refuses XML 1.0 illegal control characters and lone surrogates with column, row and code point.
- **Deterministic row-to-mapping iterator**: reads row 1 of the first worksheet as headers and maps rows 2..N to string dictionaries that produce byte-identical XML to the equivalent CSV.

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

- **Legacy binary `.xls` (BIFF) workbooks**: not supported; convert legacy files to `.xlsx` explicitly and preserve account identifiers as text at source.
- **Multi-sheet payment batches and sheet selection**: only the first worksheet (`sheetnames[0]`) is read so one workbook maps deterministically to one batch; consolidate multiple sheets before running.
- **Live formula evaluation and VBA macros**: workbooks open in `read_only=True, data_only=True` mode; uncached formulas read as empty and macros never run.
- **Damaged numeric identifiers**: re-formatting a corrupted numeric IBAN cell as `Text` cannot restore stripped leading zeros; re-export the raw string from the source ERP or treasury system.
- **Password-encrypted workbooks**: pre-decrypt encrypted OOXML files upstream (for example with `msoffcrypto-tool`) before passing plaintext to `pain001`.
- **Other payment input formats**: use [`pain001-loader-mt101`](https://github.com/sebastienrousseau/pain001-loader-mt101) for SWIFT MT101 messages or `pain001`'s built-in loaders for CSV, JSON, JSONL and SQLite.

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

Copyright &copy; 2026 <a href="https://sebastienrousseau.com/" rel="author">Sebastien Rousseau</a>.

<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->

# Packaging notes for distribution maintainers

This page is for people packaging `pain001-loader-xlsx` for a Linux or BSD
distribution or an internal artifact repository. End users install from PyPI;
see the README.

## Licence grant

Dual-licensed `Apache-2.0 OR MIT` at your option. Source and wheel
distributions carry `LICENSE`, `LICENSE-APACHE` and `LICENSE-MIT`, and every
source file carries an SPDX header.

## Minimum toolchain policy

Python 3.11 or newer; full policy in [`POLICIES.md`](POLICIES.md). Pure Python
built with Hatchling (`hatchling >= 1.21`), requiring `pain001 >= 0.0.96, < 1`
and `openpyxl >= 3.1, < 4`. Standalone static (`musl`) binaries are not
applicable because this package is a pure-Python plugin library registered via
`pain001.loaders` entry points.

## Dependency pin model

- `pyproject.toml` declares `pain001 >= 0.0.96, < 1` and
  `openpyxl >= 3.1, < 4`.
- `requirements/*.txt` are hash-pinned (`pip install --require-hashes`) from
  `requirements/*.in` via `uv pip compile --generate-hashes` and audited on
  every push with `pip-audit`.
- `dependency-baseline.json` and `scripts/check_dependencies.py` hold the
  third-party package count so dependencies cannot grow silently.

## Building from source and staged installation

```bash
git clone https://github.com/sebastienrousseau/pain001-loader-xlsx
cd pain001-loader-xlsx
git checkout v<version>          # signed tag; verify against KEYS.asc
python3 -m build --no-isolation  # produces dist/*.whl and dist/*.tar.gz
```

Reproducibility is verified in CI via `make reproducible`
(`scripts/check_reproducible.py`), building wheel and sdist twice under
`SOURCE_DATE_EPOCH` and `PYTHONHASHSEED=0` and comparing SHA-256 digests.

`GNUmakefile` supports `PREFIX` (default `/usr/local`) and `DESTDIR` staging of
documentation and licence files for downstream packaging recipes:

```bash
make DESTDIR=/tmp/stage PREFIX=/usr install
```

## Offline test execution

With `pain001`, `openpyxl` and `pytest` installed in the build environment:

```bash
pytest tests/ --no-cov -q
```

Every test builds synthetic workbooks in temporary directories and runs
completely offline.

## Signature and provenance verification

Tags are SSH-signed (`KEYS.asc`), and GitHub Releases attach keyless Sigstore
signatures (`.sig` / `.pem`), SLSA Build Level 3 provenance and SPDX and
CycloneDX SBOMs. Verification commands live in
[`pkg/VERIFY.md`](../pkg/VERIFY.md).

## Distribution status and Repology

`pain001-loader-xlsx` is distributed on PyPI as a universal wheel and sdist.
Because it is an entry-point library plugin with no standalone CLI executable,
upstream does not ship a container image or native deb, rpm, Homebrew, AUR or
Nix packages, and Repology currently tracks zero distro packages for it.

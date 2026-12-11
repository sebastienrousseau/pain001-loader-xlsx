# SPDX-FileCopyrightText: 2026 Sebastien Rousseau <sebastienrousseau@users.noreply.github.com>
# SPDX-License-Identifier: Apache-2.0 OR MIT
"""Tests for Unix staging and L3 stdlib verification scripts."""

from __future__ import annotations

import importlib.util
import json
import subprocess
import sys
from pathlib import Path
from types import ModuleType

ROOT = Path(__file__).resolve().parents[1]


def _load_script(name: str) -> ModuleType:
    path = ROOT / "scripts" / f"{name}.py"
    spec = importlib.util.spec_from_file_location(name, path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def test_gnumakefile_staged_install_and_uninstall(tmp_path: Path) -> None:
    """Verify GNUmakefile PREFIX/DESTDIR install and uninstall contract."""
    stage = tmp_path / "stage"
    res = subprocess.run(
        ["make", f"DESTDIR={stage}", "install"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=False,
    )
    assert res.returncode == 0, res.stderr
    lic = (
        stage
        / "usr"
        / "local"
        / "share"
        / "licenses"
        / "pain001-loader-xlsx"
        / "LICENSE"
    )
    assert lic.is_file()
    unres = subprocess.run(
        ["make", f"DESTDIR={stage}", "uninstall"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=False,
    )
    assert unres.returncode == 0, unres.stderr
    assert not lic.exists()


def test_check_api_and_dependencies_and_links_pass(tmp_path: Path) -> None:
    """Stdlib API, dependency-ratchet and link checkers pass on repository."""
    api = _load_script("check_api")
    deps = _load_script("check_dependencies")
    links = _load_script("check_links")

    assert api.main(["--root", str(ROOT)]) == 0
    assert deps.main(["--root", str(ROOT)]) == 0
    assert links.main(["--root", str(ROOT)]) == 0

    (tmp_path / "pyproject.toml").write_text(
        '[project]\ndependencies = ["a>=1", "b>=1"]\n', encoding="utf-8"
    )
    (tmp_path / "dependency-baseline.json").write_text(
        json.dumps({"pyproject.toml:runtime": 1}) + "\n", encoding="utf-8"
    )
    assert deps.main(["--root", str(tmp_path)]) == 1

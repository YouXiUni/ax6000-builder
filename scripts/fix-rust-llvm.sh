#!/bin/bash
set -euo pipefail
# Run after feeds installation, from the firmware source directory.
# Rust CI LLVM artifacts can expire; build LLVM from the verified Rust source.
python3 - <<'PY'
from pathlib import Path
p = Path('feeds/packages/lang/rust/Makefile')
s = p.read_text()
old = '--set=llvm.download-ci-llvm=true'
new = '--set=llvm.download-ci-llvm=false'
if old not in s and new not in s:
    raise SystemExit('Rust LLVM configuration changed upstream; review required')
p.write_text(s.replace(old, new))
assert new in p.read_text() and old not in p.read_text()
print('Rust: LLVM will be compiled from source; CI artifact download disabled.')
PY

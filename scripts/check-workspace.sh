#!/usr/bin/env bash
# Espejo local de la CI mínima (T006.b): fmt, clippy, suites y check desktop.
# La CI además compila los targets Linux/Windows; este script no empaqueta.
set -euo pipefail

repository_root="$(git rev-parse --show-toplevel)"
cd "$repository_root"

echo "==> cargo fmt --all -- --check"
cargo fmt --all -- --check

echo "==> cargo clippy --workspace --all-targets --features rskills-desktop/test-support --locked -- -D warnings"
cargo clippy --workspace --all-targets --features rskills-desktop/test-support --locked -- -D warnings

echo "==> cargo test -p rskills-core -p rskills-infra -p rskills-cli --locked"
cargo test -p rskills-core -p rskills-infra -p rskills-cli --locked

echo "==> cargo check -p rskills-desktop --locked"
cargo check -p rskills-desktop --locked

echo "==> git diff --check"
git diff --check

echo "workspace checks: ok"

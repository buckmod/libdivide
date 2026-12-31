#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
compiler=${1:-clang}
work=$(mktemp -d)
cleanup() {
    (cd "$work" && ./buck2 kill) >/dev/null 2>&1 || true
    rm -rf "$work"
}
trap cleanup EXIT

mkdir -p "$work/vendor/port"
tar --exclude=.git --exclude=buck-out --exclude=.buckconfig.local -cf - . |
    tar -xf - -C "$work/vendor/port"
cp -r .buckconfig buck2 toolchains tests/consumer.cc "$work/"
cd "$work"
cat > MODULE.bzl <<'MODULE'
module("consumer", deps = {"dep": local("vendor/port", package = "buckmod/libdivide")})
MODULE
cat > BUCK <<'BUCK'
cxx_test(
    name = "divide",
    srcs = ["consumer.cc"],
    deps = ["dep//:libdivide"],
)
BUCK
./buck2 mod resolve
./buck2 mod check
./buck2 mod inspect dep --targets
./buck2 targets dep//tests: > test-targets
test ! -s test-targets
args=(-c "cxx.compiler=$compiler" -j "${JOBS:-8}")
./buck2 test //: "${args[@]}"

# libdivide for Buckmod

Use [libdivide v5.4.0](https://github.com/ridiculousfish/libdivide/tree/v5.4.0) in a Linux Buck2
project. Buck2 verifies the upstream source archive by SHA-256 and builds
the target with the consuming project's toolchain.

## Use the library

From a [Buck2 C++ Starter](https://github.com/buckmod/buck2-cpp-starter)
workspace with this checkout in `vendor/libdivide`, run

```sh
./buckmod add buckmod/libdivide --path vendor/libdivide --yes
./buck2 mod check
./buck2 mod inspect libdivide --targets
```

The Registry package ID for this revision is `buckmod/libdivide@5.4.0.1`.
Include `<libdivide.h>` and add the dependency in your BUCK file.

```python
cxx_binary(
    name = "example",
    srcs = ["main.cc"],
    deps = ["libdivide//:libdivide"],
)
```

The header-only target includes the scalar and vector APIs, the constant
division headers and the precomputed 16-bit tables. Select a vector API
in the translation unit that uses it, for example with `LIBDIVIDE_SSE2`
on x86-64. The package leaves the project's CPU flags unchanged.

## Verify the port

Run from this repository with DotSlash, Python 3, binutils and the
selected compiler installed. Clang uses libc++ and GCC uses libstdc++.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler="$compiler" -j 6
    tests/consumer.sh "$compiler"
done
```

Tests run the upstream C99 and C++ programs and the wide division
regression tests. On x86-64 they also exercise the SSE2 API.
The consumer compares regular and branch-free division with native division.

[The consumer test](tests/consumer.cc) runs in a separate workspace that
imports this package via a local dependency.

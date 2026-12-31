_HEADERS = [
    "constant_fast_div.h",
    "constant_fast_div.hpp",
    "libdivide.h",
    "s16_ldparams.h",
    "s16_ldparams.hpp",
    "u16_ldparams.h",
    "u16_ldparams.hpp",
]

http_archive(
    name = "source",
    urls = ["https://codeload.github.com/ridiculousfish/libdivide/tar.gz/refs/tags/v5.4.0"],
    sha256 = "077e8ce6c783d1b4402aa6d77f643f88f37feb80e9896c30e19a62cc0a3f5576",
    strip_prefix = "libdivide-5.4.0",
    type = "tar.gz",
    sub_targets = {
        "tester": ["test/tester.cpp"],
        "test_c99": ["test/test_c99.c"],
        "test_divlu": ["test/test_divlu.c", "doc/divlu.c"],
    } | {name: [name] for name in _HEADERS},
    visibility = ["//tests:"],
)

cxx_library(
    name = "libdivide",
    header_namespace = "",
    exported_headers = {name: ":source[{}]".format(name) for name in _HEADERS},
    visibility = ["PUBLIC"],
)

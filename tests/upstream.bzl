def register_tests():
    for name in ["tester", "test_c99", "test_divlu"]:
        native.cxx_test(
            name = name,
            srcs = ["//:source[{}]".format(name)],
            compiler_flags = ["-O2"] if name == "tester" else ["-std=c99"],
            deps = ["//:libdivide"],
        )

    native.cxx_test(
        name = "tester_sse2",
        srcs = ["//:source[tester]"],
        preprocessor_flags = ["-DLIBDIVIDE_SSE2"],
        compiler_flags = ["-O2"],
        target_compatible_with = ["prelude//cpu/constraints:cpu[x86_64]"],
        deps = ["//:libdivide"],
    )

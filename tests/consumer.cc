#include <libdivide.h>
#include <cstdint>

int main() {
    for (std::uint64_t d = 3; d < 257; ++d) {
        const libdivide::divider<std::uint64_t> basic(d);
        const libdivide::branchfree_divider<std::uint64_t> fast(d);
        const std::uint64_t n = UINT64_MAX - d;
        if (n / basic != n / d || n / fast != n / d)
            return 1;
    }
    return 0;
}

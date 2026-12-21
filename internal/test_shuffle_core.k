namespace test_shuffle_core;

import std;

inline fn next_lcg(state: i64) -> i64 {
    return (state * 1103515245 + 12345) & 2147483647;
}

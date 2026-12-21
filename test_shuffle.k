namespace test_shuffle;

import std;
import .internal.test_shuffle_core;

struct ShuffleOrder {
    ok:    bool   = false,
    rc:    i64    = 0,
    count: i64    = 0,
    order: i64[8] = [0; 8],
}

inline fn shuffle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_case_count_or_seed"; }
    return "unknown_error";
}

inline fn reorder_cases(n: i64, seed: i64) -> ShuffleOrder {
    if n <= 0 || n > 8 || seed < 0 {
        return ShuffleOrder { ok: false, rc: 1, .. };
    }
    var out = ShuffleOrder { ok: true, rc: 0, count: n, .. };
    for i in 0..n { out.order[i] = i; }
    var state = seed;
    var i = n - 1;
    while i > 0 {
        state = test_shuffle_core::next_lcg(state);
        let j = state % (i + 1);
        let tmp = out.order[i];
        out.order[i] = out.order[j];
        out.order[j] = tmp;
        i -= 1;
    }
    return out;
}

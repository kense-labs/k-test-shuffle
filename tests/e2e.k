import std;
import test_shuffle from "..";

fn main() {
    let a = test_shuffle::reorder_cases(5, 42);
    let b = test_shuffle::reorder_cases(5, 42);
    assert(a.ok && b.ok && a.count == 5);
    var sum: i64 = 0;
    for i in 0..5 {
        assert(a.order[i] == b.order[i]);
        sum += a.order[i];
    }
    assert(sum == 10);

    let bad = test_shuffle::reorder_cases(0, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(test_shuffle::shuffle_diagnostic(bad.rc) == "invalid_case_count_or_seed");
    assert(test_shuffle::shuffle_diagnostic(99) == "unknown_error");
    print("E2E OK");
}

import std;
import test_shuffle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 0..5 {
        for seed in -1..5 {
            let exp = n > 0 && seed >= 0;
            let r = test_shuffle::reorder_cases(n, seed);
            var post = false;
            if exp {
                var seen: i64 = 0;
                var valid_perm = r.rc == 0 && r.count == n;
                for i in 0..n {
                    let v = r.order[i];
                    if v < 0 || v >= n { valid_perm = false; }
                    else { seen = seen | (1 << v); }
                }
                // Also verify deterministic oracle match on order[0]
                var sim: i64[8] = [0; 8];
                for i in 0..n { sim[i] = i; }
                var st = seed;
                var k = n - 1;
                while k > 0 {
                    st = (st * 1103515245 + 12345) & 2147483647;
                    let j = st % (k + 1);
                    let t = sim[k]; sim[k] = sim[j]; sim[j] = t;
                    k -= 1;
                }
                post = valid_perm && seen == ((1 << n) - 1) && r.order[0] == sim[0];
            } else {
                post = r.rc == 1 && r.count == 0;
            }
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}

namespace industry_sampling_core;

import std;

inline fn strictly_increasing(ts: const i64[:], n: i64) -> bool {
    for i in 1..n {
        if ts[i] <= ts[i - 1] { return false; }
    }
    return true;
}

namespace industry_sampling;

import std;
import .internal.industry_sampling_core;

struct ResampleResult {
    ok:           bool = false,
    rc:           i64  = 0,
    interpolated: i64  = 0,
}

inline fn sampling_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "insufficient_or_unsorted_timestamps"; }
    return "target_time_outside_sample_span";
}

inline fn resample(ts: const i64[:], vals: const i64[:], n: i64, target_t: i64) -> ResampleResult {
    if n < 2 || n > ts.len || n > vals.len || !industry_sampling_core::strictly_increasing(ts, n) {
        return ResampleResult { ok: false, rc: 1, .. };
    }
    if target_t < ts[0] || target_t > ts[n - 1] {
        return ResampleResult { ok: false, rc: 2, .. };
    }
    var res = ResampleResult { ok: true, rc: 0, interpolated: vals[n - 1] };
    for i in 0..(n - 1) {
        if target_t >= ts[i] && target_t <= ts[i + 1] {
            let dt = ts[i + 1] - ts[i];
            let v = vals[i] + ((target_t - ts[i]) * (vals[i + 1] - vals[i])) / dt;
            res.interpolated = v;
            break;
        }
    }
    return res;
}

import std;
import industry_sampling from "..";

fn main() {
    let ts: const i64[3] = [0, 10, 30];
    let vs: const i64[3] = [100, 200, 400];
    let r = industry_sampling::resample(ts[..], vs[..], 3, 20);
    assert(r.ok && r.interpolated == 300);

    let bad = industry_sampling::resample(ts[..], vs[..], 3, 40);
    assert(!bad.ok && bad.rc == 2);
    assert(industry_sampling::sampling_diagnostic(bad.rc) == "target_time_outside_sample_span");

    let b1 = industry_sampling::resample(ts[..], vs[..], 1, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(industry_sampling::sampling_diagnostic(0) == "ok");
    assert(industry_sampling::sampling_diagnostic(1) == "insufficient_or_unsorted_timestamps");
    print("E2E OK");
}

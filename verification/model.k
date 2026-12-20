import std;
import industry_sampling from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let t1s:     const i64[2] = [0, 10];
    let targets: const i64[8] = [-5, 0, 5, 10, 15, 20, 25, 30];
    for ti in 0..2 {
        for ki in 0..8 {
            let ts: const i64[3] = [0, t1s[ti], 20];
            let vs: const i64[3] = [0, 100, 200];
            let sorted = t1s[ti] > 0;
            let in_rng = targets[ki] >= 0 && targets[ki] <= 20;
            let exp = sorted && in_rng;
            let r = industry_sampling::resample(ts[..], vs[..], 3, targets[ki]);
            let post = if exp { r.rc == 0 && r.interpolated == targets[ki] * 10 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}

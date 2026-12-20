import std;
import ml_pipeline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s0 in 1..4 {
        for s1 in 1..4 {
            let st = [s0, s1];
            let res = ml_pipeline::save_pipeline(st[..], 4);
            let expected = (s0 != 3) && (s1 == 3);
            let post = if expected {
                res.rc == 0 && res.stage_count == 2 && res.checksum > 0
            } else {
                res.rc == 3
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}

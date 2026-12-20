import std;
import ml_pipeline from "..";

fn main() {
    let st = [1, 2, 3];
    let a = ml_pipeline::save_pipeline(st[..], 8);
    let b = ml_pipeline::save_pipeline(st[..], 8);
    assert(a.ok && a.stage_count == 3 && a.checksum == b.checksum && a.checksum > 0);

    let no_est = [1, 2];
    let bad = ml_pipeline::save_pipeline(no_est[..], 8);
    assert(!bad.ok && bad.rc == 3);
    assert(ml_pipeline::pipeline_diagnostic(bad.rc) == "pipeline must end with a single estimator stage");
    print("E2E OK");
}

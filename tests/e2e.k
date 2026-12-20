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

    let b1 = ml_pipeline::save_pipeline(st[..], 0);
    assert(!b1.ok && b1.rc == 1);
    let bad_code = [1, 9, 3];
    let b2 = ml_pipeline::save_pipeline(bad_code[..], 4);
    assert(!b2.ok && b2.rc == 2);
    let dup_est = [3, 3];
    let b3 = ml_pipeline::save_pipeline(dup_est[..], 4);
    assert(!b3.ok && b3.rc == 3);
    assert(ml_pipeline::pipeline_diagnostic(0) == "ok");
    assert(ml_pipeline::pipeline_diagnostic(1) == "invalid stage list or feature dim");
    assert(ml_pipeline::pipeline_diagnostic(2) == "invalid stage code (expect 1=scaler, 2=encoder, 3=estimator)");
    print("E2E OK");
}

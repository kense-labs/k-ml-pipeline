namespace ml_pipeline;

import std;
import .internal.ml_pipeline_core;

struct PipelineArtifact {
    ok:             bool = false,
    rc:             i64  = 0,
    stage_count:    i64  = 0,
    checksum:       i64  = 0,
    schema_version: i64  = 1,
}

inline fn pipeline_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid stage list or feature dim"; }
    if rc == 2 { return "invalid stage code (expect 1=scaler, 2=encoder, 3=estimator)"; }
    return "pipeline must end with a single estimator stage";
}

// stage codes: 1=scaler, 2=encoder, 3=estimator (must appear exactly once and last)
inline fn save_pipeline(stages: const i64[:], feature_dim: i64) -> PipelineArtifact {
    let n = stages.len;
    if n < 1 || n > 8 || feature_dim < 1 {
        return PipelineArtifact { ok: false, rc: 1, .. };
    }
    var est_count: i64 = 0;
    var h:         i64 = ml_pipeline_core::fnv_step(216613626, feature_dim);
    for i in 0..n {
        let s = stages[i];
        if s < 1 || s > 3 { return PipelineArtifact { ok: false, rc: 2, .. }; }
        if s == 3 { est_count += 1; }
        h = ml_pipeline_core::fnv_step(h, s);
    }
    if stages[n - 1] != 3 {
        return PipelineArtifact { ok: false, rc: 3, .. };
    }
    if est_count != 1 {
        return PipelineArtifact { ok: false, rc: 3, .. };
    }
    return PipelineArtifact { ok: true, rc: 0, stage_count: n, checksum: h, schema_version: 1 };
}

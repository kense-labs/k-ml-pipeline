namespace ml_pipeline_core;

import std;

inline fn fnv_step(h: i64, v: i64) -> i64 {
    return ((h ^ v) * 16777619) & 2147483647;
}

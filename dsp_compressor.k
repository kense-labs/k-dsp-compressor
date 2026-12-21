namespace dsp_compressor;

import std;
import .internal.dsp_compressor_core;

struct CompSpec {
    level:     i64 = 800,
    threshold: i64 = 400,
    ratio:     i64 = 4,
}

struct CompResult {
    ok:             bool = false,
    rc:             i64  = 0,
    out_level:      i64  = 0,
    gain_reduction: i64  = 0,
}

inline fn compressor_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_level_or_threshold"; }
    if rc == 2 { return "invalid_compression_ratio"; }
    return "unknown_error";
}

inline fn compress_level(req: CompSpec&) -> CompResult {
    if req.level < 0 || req.threshold < 0 {
        return CompResult { ok: false, rc: 1, .. };
    }
    if req.ratio < 1 || req.ratio > 20 {
        return CompResult { ok: false, rc: 2, .. };
    }
    if req.level <= req.threshold {
        return CompResult { ok: true, rc: 0, out_level: req.level, gain_reduction: 0 };
    }
    let out = req.threshold + dsp_compressor_core::compressed_over(req.level - req.threshold, req.ratio);
    return CompResult { ok: true, rc: 0, out_level: out, gain_reduction: req.level - out };
}

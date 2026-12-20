import std;
import dsp_compressor from "..";

fn main() {
    var c = dsp_compressor::CompSpec { level: 440, threshold: 400, ratio: 4 };
    let r = dsp_compressor::compress_level(c);
    assert(r.ok && r.out_level == 410 && r.gain_reduction == 30);

    var bad = dsp_compressor::CompSpec { level: 500, threshold: 400, ratio: 0 };
    let e = dsp_compressor::compress_level(bad);
    assert(!e.ok && e.rc == 2);
    assert(dsp_compressor::compressor_diagnostic(e.rc) == "invalid_compression_ratio");
    assert(dsp_compressor::compressor_diagnostic(0) == "ok");
    assert(dsp_compressor::compressor_diagnostic(1) == "negative_level_or_threshold");
    assert(dsp_compressor::compressor_diagnostic(2) == "invalid_compression_ratio");
    assert(dsp_compressor::compressor_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_compressor::CompSpec { level: -1, threshold: 400, ratio: 4 };
    let cov_r_1 = dsp_compressor::compress_level(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_lo = dsp_compressor::CompSpec { level: 200, threshold: 400, ratio: 4 };
    let cov_rl = dsp_compressor::compress_level(cov_lo);
    assert(cov_rl.ok && cov_rl.out_level == 200 && cov_rl.gain_reduction == 0);
    print("E2E OK");
}

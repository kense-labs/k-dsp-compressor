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
    print("E2E OK");
}

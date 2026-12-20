import std;
import dsp_compressor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lvs:  i64[3] = [300, 440, 800];
    let rats: i64[2] = [0, 4];
    for li in 0..3 {
        for ri in 0..2 {
            let lv = lvs[li];
            let rt = rats[ri];
            var c = dsp_compressor::CompSpec { level: lv, threshold: 400, ratio: rt };
            let res = dsp_compressor::compress_level(c);
            let exp = rt >= 1;
            let exp_out = if lv <= 400 { lv } else { 400 + (lv - 400) / 4 };
            let post = if exp {
                res.rc == 0 && res.out_level == exp_out && res.gain_reduction == lv - exp_out
            } else {
                res.rc > 0 && res.out_level == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}

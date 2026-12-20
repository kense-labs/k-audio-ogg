import std;
import audio_ogg from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ver in 0..2 {
        for segs in 1..3 {
            for tr in 0..2 {
                let buf = audio_ogg::build_ogg_fixture(ver, segs, 10, tr == 1);
                let res = audio_ogg::read_page(buf[..]);
                let exp = (ver == 0) && (tr == 0);
                let post = if exp {
                    res.rc == 0 && res.segment_count == segs && res.payload_bytes == segs * 10
                } else {
                    res.rc > 0 && res.payload_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}

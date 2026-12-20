import std;
import audio_ogg from "..";

fn main() {
    let p = audio_ogg::build_ogg_fixture(0, 2, 10, false);
    let r = audio_ogg::read_page(p[..]);
    assert(r.ok && r.segment_count == 2 && r.payload_bytes == 20 && r.bos);

    let trunc = audio_ogg::build_ogg_fixture(0, 2, 10, true);
    let e = audio_ogg::read_page(trunc[..]);
    assert(!e.ok && e.rc == 3);
    assert(audio_ogg::ogg_diagnostic(e.rc) == "truncated_ogg_page");
    print("E2E OK");
}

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
    assert(audio_ogg::ogg_diagnostic(0) == "ok");
    assert(audio_ogg::ogg_diagnostic(1) == "invalid_oggs_signature");
    assert(audio_ogg::ogg_diagnostic(2) == "unsupported_ogg_version");
    assert(audio_ogg::ogg_diagnostic(3) == "truncated_ogg_page");
    assert(audio_ogg::ogg_diagnostic(99) == "unknown_error");
    let cov_r_1 = audio_ogg::read_page("");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_v1 = audio_ogg::build_ogg_fixture(1, 2, 10, false);
    let cov_e2 = audio_ogg::read_page(cov_v1[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_o2 = audio_ogg::build_ogg_fixture(0, 5, 10, false);
    let cov_e3 = audio_ogg::read_page(cov_o2[0..28]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}

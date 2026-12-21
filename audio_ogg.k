namespace audio_ogg;

import std;
import .internal.audio_ogg_core;

struct OggPage {
    ok:            bool = false,
    rc:            i64  = 0,
    segment_count: i64  = 0,
    payload_bytes: i64  = 0,
    bos:           bool = false,
}

inline fn ogg_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_oggs_signature"; }
    if rc == 2 { return "unsupported_ogg_version"; }
    if rc == 3 { return "truncated_ogg_page"; }
    return "unknown_error";
}

inline fn build_ogg_fixture(ver: i64, segs: i64, seg_len: i64, trunc: bool) -> u8[>..] {
    return audio_ogg_core::build_ogg_page(ver, segs, seg_len, trunc);
}

inline fn read_page(data: const u8[:]) -> OggPage {
    if data.len < 27 || data[0] != 79 || data[1] != 103 || data[2] != 103 || data[3] != 83 {
        return OggPage { ok: false, rc: 1, .. };
    }
    if data[4] != 0 {
        return OggPage { ok: false, rc: 2, .. };
    }
    let nsegs = data[26] as i64;
    if 27 + nsegs > data.len {
        return OggPage { ok: false, rc: 3, .. };
    }
    var payload_bytes: i64 = 0;
    for i in 0..nsegs {
        payload_bytes += data[27 + i] as i64;
    }
    if 27 + nsegs + payload_bytes > data.len {
        return OggPage { ok: false, rc: 3, .. };
    }
    let bos = (((data[5] as i64) / 2) % 2) == 1;
    return OggPage { ok: true, rc: 0, segment_count: nsegs, payload_bytes: payload_bytes, bos: bos };
}

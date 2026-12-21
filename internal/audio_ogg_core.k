namespace audio_ogg_core;

import std;

inline fn build_ogg_page(ver: i64, segs: i64, seg_len: i64, trunc: bool) -> u8[>..] {
    var out: u8[>..] = [];
    out.append("OggS");
    out.push(ver as u8);
    out.push(2);
    for _ in 0..20 { out.push(0); }
    out.push(segs as u8);
    for _ in 0..segs { out.push(seg_len as u8); }
    let total = segs * seg_len;
    let actual = if trunc && total >= 4 { total - 4 } else { total };
    for _ in 0..actual { out.push(1); }
    return out;
}

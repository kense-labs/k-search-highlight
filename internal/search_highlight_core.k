namespace search_highlight_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn match_at(hay: const u8[:], pos: i64, needle: const u8[:]) -> bool {
    if pos + needle.len > hay.len { return false; }
    for j in 0..needle.len {
        if _k_at(hay[..], pos + j) != _k_at(needle[..], j) { return false; }
    }
    return true;
}

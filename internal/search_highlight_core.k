namespace search_highlight_core;

import std;

fn match_at(hay: const u8[:], pos: i64, needle: const u8[:]) -> bool {
    if pos + needle.len > hay.len { return false; }
    for j in 0..needle.len {
        if hay[pos + j] != needle[j] { return false; }
    }
    return true;
}

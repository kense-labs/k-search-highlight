namespace search_highlight;

import std;
import .internal.search_highlight_core;

struct SpanResult {
    ok:          bool = false,
    rc:          i64  = 0,
    hits:        i64  = 0,
    first_start: i64  = -1,
    first_end:   i64  = -1,
}

inline fn highlight_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty highlight query term";
}

inline fn find_spans(text: const u8[:], needle: const u8[:]) -> SpanResult {
    if needle.len == 0 {
        return SpanResult { ok: false, rc: 1, hits: 0, first_start: -1, first_end: -1 };
    }
    var hits: i64 = 0;
    var fs:   i64 = -1;
    var fe:   i64 = -1;
    var i:    i64 = 0;
    while i + needle.len <= text.len {
        if search_highlight_core::match_at(text, i, needle) {
            if hits == 0 { fs = i; fe = i + needle.len; }
            hits += 1;
            i += needle.len;
        } else {
            i += 1;
        }
    }
    return SpanResult { ok: true, rc: 0, hits: hits, first_start: fs, first_end: fe };
}

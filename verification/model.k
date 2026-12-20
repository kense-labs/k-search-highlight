import std;
import search_highlight from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ti in 0..3 {
        let text = if ti == 0 { "aaaa" } else if ti == 1 { "ababa" } else { "xyz" };
        for ni in 0..4 {
            let needle = if ni == 0 { "" } else if ni == 1 { "aa" } else if ni == 2 { "aba" } else { "z" };
            let exp = ni > 0;
            var wh: i64 = 0;
            var ws: i64 = -1;
            var we: i64 = -1;
            if ti == 0 && ni == 1 { wh = 2; ws = 0; we = 2; }
            else if ti == 1 && ni == 2 { wh = 1; ws = 0; we = 3; }
            else if ti == 2 && ni == 3 { wh = 1; ws = 2; we = 3; }
            let r = search_highlight::find_spans(text, needle);
            let post = if exp { r.rc == 0 && r.hits == wh && r.first_start == ws && r.first_end == we } else { r.rc > 0 && r.hits == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}

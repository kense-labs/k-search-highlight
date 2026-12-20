import std;
import search_highlight from "..";

fn main() {
    let r = search_highlight::find_spans("aaaa", "aa");
    assert(r.ok && r.hits == 2 && r.first_start == 0 && r.first_end == 2);

    let miss = search_highlight::find_spans("hello", "xyz");
    assert(miss.ok && miss.hits == 0 && miss.first_start == -1);

    let bad = search_highlight::find_spans("hello", "");
    assert(!bad.ok && bad.rc == 1);
    assert(search_highlight::highlight_diagnostic(bad.rc) == "empty highlight query term");
    print("E2E OK");
}

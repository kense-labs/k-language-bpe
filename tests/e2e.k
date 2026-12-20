import std;
import language_bpe from "..";

fn main() {
    let toks = [1, 2, 1, 2, 3];
    let r = language_bpe::merge_pair(toks[..], 1, 2, 9);
    assert(r.ok && r.merges == 2 && r.out_len == 3 && r.tokens[0] == 9 && r.tokens[1] == 9 && r.tokens[2] == 3);

    let bad = language_bpe::merge_pair(toks[..], 1, 2, -1);
    assert(!bad.ok && bad.rc == 1);
    assert(language_bpe::bpe_diagnostic(bad.rc) == "invalid token sequence (1..32) or negative merged token id");
    print("E2E OK");
}

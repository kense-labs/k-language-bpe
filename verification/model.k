import std;
import language_bpe from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ids = [-1, 0, 10];
    for ii in 0..3 {
        let nid = ids[ii];
        for reps in 1..4 {
            var toks: i64[>..] = [];
            for k in 0..reps { toks.push(1); toks.push(2); }
            let res = language_bpe::merge_pair(toks[..], 1, 2, nid);
            let expected = nid >= 0;
            let post = if expected {
                res.rc == 0 && res.merges == reps && res.out_len == reps && (res.out_len + res.merges) == toks.len
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}

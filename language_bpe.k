namespace language_bpe;

import std;
import .internal.language_bpe_core;

struct BpeResult {
    ok:      bool    = false,
    rc:      i64     = 0,
    out_len: i64     = 0,
    merges:  i64     = 0,
    tokens:  i64[32] = [0; 32],
}

inline fn bpe_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid token sequence (1..32) or negative merged token id";
}

inline fn merge_pair(tokens: const i64[:], pair_a: i64, pair_b: i64, new_id: i64) -> BpeResult {
    let n = tokens.len;
    if new_id < 0 || n < 1 || n > 32 {
        return BpeResult { ok: false, rc: 1, .. };
    }
    var out = BpeResult { ok: true, rc: 0, .. };
    var i: i64 = 0;
    while i < n {
        if i + 1 < n && language_bpe_core::pair_matches(tokens, i, pair_a, pair_b) {
            out.tokens[out.out_len & 31] = new_id;
            out.out_len += 1;
            out.merges += 1;
            i += 2;
        } else {
            out.tokens[out.out_len & 31] = tokens[i];
            out.out_len += 1;
            i += 1;
        }
    }
    return out;
}

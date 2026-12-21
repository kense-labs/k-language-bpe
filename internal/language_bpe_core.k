namespace language_bpe_core;

import std;

inline fn pair_matches(toks: const i64[:], i: i64, a: i64, b: i64) -> bool {
    return toks[i] == a && toks[i + 1] == b;
}

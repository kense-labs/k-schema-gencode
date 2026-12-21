namespace schema_gencode_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn valid_mod_name(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 31 { return false; }
    for i in s.len {
        let b = s[i];
        let ok = (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95;
        if !ok { return false; }
    }
    return true;
}

inline fn cmp_str(a: const u8[:], b: const u8[:]) -> i64 {
    let n = min(a.len, b.len);
    for i in n {
        if _k_at(a[..], i) < _k_at(b[..], i) { return -1; }
        if _k_at(a[..], i) > _k_at(b[..], i) { return 1; }
    }
    return if a.len < b.len { -1 } else if a.len > b.len { 1 } else { 0 };
}

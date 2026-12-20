namespace schema_gencode_core;

import std;

fn valid_mod_name(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 31 { return false; }
    for i in s.len {
        let b = s[i];
        let ok = (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95;
        if !ok { return false; }
    }
    return true;
}

fn cmp_str(a: const u8[:], b: const u8[:]) -> i64 {
    let n = min(a.len, b.len);
    for i in n {
        if a[i] < b[i] { return -1; }
        if a[i] > b[i] { return 1; }
    }
    if a.len < b.len { return -1; }
    if a.len > b.len { return 1; }
    return 0;
}

namespace schema_gencode;

import std;
import .internal.schema_gencode_core;

struct ImportPlan {
    modules: u8[..31][16] = [""; 16],
    count:   i64          = 0,
    deduped: i64          = 0,
}

fn gencode_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_module_name"; }
    if rc == 2 { return "self_import_cycle"; }
    return "capacity_exceeded";
}

fn plan_imports(self_mod: const u8[:], raw_csv: const u8[:], out: ImportPlan&) -> i64 {
    var next = ImportPlan { .. };
    if !schema_gencode_core::valid_mod_name(self_mod) {
        return 1;
    }
    if trim(raw_csv).len > 0 {
        for raw in split(raw_csv, ',') {
            let mod_name = trim(raw);
            if !schema_gencode_core::valid_mod_name(mod_name) {
                return 1;
            }
            if mod_name == self_mod {
                return 2;
            }
            var seen = false;
            for i in next.count {
                if next.modules[i][..] == mod_name {
                    seen = true;
                    break;
                }
            }
            if seen {
                next.deduped += 1;
                continue;
            }
            if next.count >= 16 {
                return 3;
            }
            next.modules[next.count] = mod_name;
            next.count += 1;
        }
    }
    // Canonical alphabetical sort for deterministic byte-identical codegen
    for i in 1..next.count {
        var j = i;
        while j > 0 && schema_gencode_core::cmp_str(next.modules[j - 1][..], next.modules[j][..]) > 0 {
            let tmp = next.modules[j - 1];
            next.modules[j - 1] = next.modules[j];
            next.modules[j] = tmp;
            j -= 1;
        }
    }
    out = next;
    return 0;
}

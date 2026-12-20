import std;
import schema_gencode from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for self_ok in 2 {
        for has_cyc in 2 {
            for has_bad in 2 {
                for rev_dup in 2 {
                    let self_m = if self_ok == 1 { "svc" } else { "Bad-Svc" };
                    var csv = str(if rev_dup == 1 { "z_mod, a_mod, z_mod" } else { "a_mod, z_mod" });
                    if has_cyc == 1 { csv.append(", svc"); }
                    if has_bad == 1 { csv.append(", BAD!"); }
                    let expected = self_ok == 1 && has_cyc == 0 && has_bad == 0;
                    var plan = schema_gencode::ImportPlan { .. };
                    let rc = schema_gencode::plan_imports(self_m, csv[..], plan);
                    let actual = rc == 0;
                    let post = if expected {
                        plan.count == 2 && plan.modules[0][..] == "a_mod" && plan.modules[1][..] == "z_mod" && plan.deduped == rev_dup
                    } else {
                        plan.count == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}

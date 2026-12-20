import std;
import schema_gencode from "..";

fn main() {
    var plan = schema_gencode::ImportPlan { .. };
    assert(schema_gencode::plan_imports("app", "std, crypto_tls, std, net", plan) == 0);
    assert(plan.count == 3 && plan.deduped == 1);
    assert(plan.modules[0][..] == "crypto_tls" && plan.modules[1][..] == "net" && plan.modules[2][..] == "std");

    // Self-import cycle rejected
    let rc_c = schema_gencode::plan_imports("app", "std, app", plan);
    assert(rc_c == 2 && schema_gencode::gencode_diagnostic(rc_c) == "self_import_cycle");

    assert(schema_gencode::plan_imports("app", "ab, a, abc", plan) == 0 && plan.modules[0][..] == "a" && plan.modules[1][..] == "ab" && plan.modules[2][..] == "abc");
    assert(schema_gencode::plan_imports("BAD!", "std", plan) == 1);
    assert(schema_gencode::plan_imports("app", "std, BAD!", plan) == 1);
    assert(schema_gencode::plan_imports("app", "m01,m02,m03,m04,m05,m06,m07,m08,m09,m10,m11,m12,m13,m14,m15,m16,m17", plan) == 3);
    assert(schema_gencode::gencode_diagnostic(3) == "capacity_exceeded");
    print("E2E OK");
}

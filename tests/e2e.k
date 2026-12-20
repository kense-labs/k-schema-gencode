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
    print("E2E OK");
}

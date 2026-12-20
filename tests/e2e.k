import std;
import etl_reconcile from "..";

fn main() {
    let r = etl_reconcile::compare_totals(100, 100, 5000, 5002, 2);
    assert(r.ok && r.row_diff == 0 && r.sum_drift == 2);

    let bad = etl_reconcile::compare_totals(100, 100, 5000, 5005, 2);
    assert(!bad.ok && bad.rc == 3 && bad.sum_drift == 5);
    assert(etl_reconcile::reconcile_diagnostic(bad.rc) == "total sum drift exceeds tolerance");
    print("E2E OK");
}

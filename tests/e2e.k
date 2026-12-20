import std;
import etl_reconcile from "..";

fn main() {
    let r = etl_reconcile::compare_totals(100, 100, 5000, 5002, 2);
    assert(r.ok && r.row_diff == 0 && r.sum_drift == 2);

    let bad = etl_reconcile::compare_totals(100, 100, 5000, 5005, 2);
    assert(!bad.ok && bad.rc == 3 && bad.sum_drift == 5);
    assert(etl_reconcile::reconcile_diagnostic(bad.rc) == "total sum drift exceeds tolerance");
    // edge coverage
    let e_neg = etl_reconcile::compare_totals(-1, 0, 0, 0, 0);
    assert(!e_neg.ok && e_neg.rc == 1 && etl_reconcile::reconcile_diagnostic(e_neg.rc) == "invalid negative row count or tolerance");
    let e_row = etl_reconcile::compare_totals(10, 9, 100, 100, 0);
    assert(!e_row.ok && e_row.rc == 2 && e_row.row_diff == 1 && etl_reconcile::reconcile_diagnostic(e_row.rc) == "source and target row counts differ");
    print("E2E OK");
}

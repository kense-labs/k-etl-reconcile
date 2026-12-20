import std;
import etl_reconcile from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for rdiff in 0..2 {
        for diff in 0..4 {
            for tol in -1..3 {
                let exp = tol >= 0 && rdiff == 0 && diff <= tol;
                let r = etl_reconcile::compare_totals(10, 10 + rdiff, 100, 100 + diff, tol);
                let post = if exp { r.rc == 0 && r.row_diff == 0 && r.sum_drift == diff } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

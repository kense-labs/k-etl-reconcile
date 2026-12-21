namespace etl_reconcile;

import std;
import .internal.etl_reconcile_core;

struct ReconcileResult {
    ok:        bool = false,
    rc:        i64  = 0,
    row_diff:  i64  = 0,
    sum_drift: i64  = 0,
}

inline fn reconcile_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid negative row count or tolerance"; }
    if rc == 2 { return "source and target row counts differ"; }
    return "total sum drift exceeds tolerance";
}

inline fn compare_totals(src_rows: i64, dst_rows: i64, src_sum: i64, dst_sum: i64, tolerance: i64) -> ReconcileResult {
    if src_rows < 0 || dst_rows < 0 || tolerance < 0 {
        return ReconcileResult { ok: false, rc: 1, row_diff: 0, sum_drift: 0 };
    }
    let rdiff = etl_reconcile_core::abs_diff(src_rows, dst_rows);
    let drift = etl_reconcile_core::abs_diff(src_sum, dst_sum);
    if rdiff != 0 {
        return ReconcileResult { ok: false, rc: 2, row_diff: rdiff, sum_drift: drift };
    }
    if drift > tolerance {
        return ReconcileResult { ok: false, rc: 3, row_diff: 0, sum_drift: drift };
    }
    return ReconcileResult { ok: true, rc: 0, row_diff: 0, sum_drift: drift };
}

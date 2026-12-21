namespace cache_generation;

import std;
import .internal.cache_generation_core;

struct GenCache {
    epoch:       i64    = 1,
    entry_epoch: i64[8] = [0; 8],
    entry_val:   i64[8] = [0; 8],
}

struct EpochResult {
    ok:           bool = false,
    rc:           i64  = 0,
    new_epoch:    i64  = 0,
    live_entries: i64  = 0,
}

inline fn generation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "epoch increment must be positive";
}

inline fn put_entry(c: GenCache&, slot: i64, val: i64) -> bool {
    if slot < 0 || slot >= 8 { return false; }
    c.entry_epoch[slot] = c.epoch;
    c.entry_val[slot] = val;
    return true;
}

inline fn advance_epoch(c: GenCache&, delta: i64) -> EpochResult {
    if delta <= 0 {
        return EpochResult { ok: false, rc: 1, new_epoch: c.epoch, live_entries: 0 };
    }
    c.epoch += delta;
    var live: i64 = 0;
    for i in 0..8 {
        if cache_generation_core::entry_valid(c.entry_epoch[i], c.epoch) { live += 1; }
    }
    return EpochResult { ok: true, rc: 0, new_epoch: c.epoch, live_entries: live };
}

namespace cache_generation_core;

import std;

inline fn entry_valid(entry_epoch: i64, cur_epoch: i64) -> bool {
    return entry_epoch == cur_epoch;
}

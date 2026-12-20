import std;
import cache_generation from "..";

fn main() {
    var c = cache_generation::GenCache { epoch: 1, .. };
    assert(cache_generation::put_entry(c, 0, 42));
    let r = cache_generation::advance_epoch(c, 1);
    assert(r.ok && r.new_epoch == 2 && r.live_entries == 0 && c.epoch == 2);

    let bad = cache_generation::advance_epoch(c, 0);
    assert(!bad.ok && bad.rc == 1 && c.epoch == 2);
    assert(cache_generation::generation_diagnostic(bad.rc) == "epoch increment must be positive");
    print("E2E OK");
}

import std;
import cache_generation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ep in 1..4 {
        for delta in 0..4 {
            for pre_ep in 1..4 {
                var c = cache_generation::GenCache { epoch: ep, .. };
                c.entry_epoch[0] = pre_ep;
                let exp = delta > 0;
                let new_ep = ep + delta;
                let wlive = if pre_ep == new_ep { 1 } else { 0 };
                let r = cache_generation::advance_epoch(c, delta);
                let post = if exp {
                    r.rc == 0 && r.new_epoch == new_ep && r.live_entries == wlive && c.epoch == new_ep
                } else {
                    r.rc > 0 && c.epoch == ep
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

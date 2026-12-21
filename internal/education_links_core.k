namespace education_links_core;

import std;

inline fn has_target(targets: const i64[:], n: i64, id: i64) -> bool {
    let lim = if n < targets.len { n } else { targets.len };
    for i in 0..lim {
        if targets[i] == id { return true; }
    }
    return false;
}

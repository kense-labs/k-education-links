namespace education_links_core;

import std;

fn has_target(targets: const i64[:], n: i64, id: i64) -> bool {
    for i in 0..n {
        if targets[i] == id { return true; }
    }
    return false;
}

namespace education_links;

import std;
import .internal.education_links_core;

struct LinkReport {
    ok:            bool = false,
    rc:            i64  = 0,
    checked_links: i64  = 0,
    broken_links:  i64  = 0,
}

inline fn links_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_target_registry"; }
    return "broken_cross_reference_links";
}

inline fn verify_links(targets: const i64[:], t_len: i64, links: const i64[:], l_len: i64) -> LinkReport {
    if t_len <= 0 || t_len > targets.len || l_len < 0 || l_len > links.len {
        return LinkReport { ok: false, rc: 1, .. };
    }
    var broken: i64 = 0;
    for i in 0..l_len {
        if !education_links_core::has_target(targets, t_len, links[i]) { broken += 1; }
    }
    if broken > 0 {
        return LinkReport { ok: false, rc: 2, checked_links: l_len, broken_links: broken };
    }
    return LinkReport { ok: true, rc: 0, checked_links: l_len, broken_links: 0 };
}

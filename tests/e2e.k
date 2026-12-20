import std;
import education_links from "..";

fn main() {
    let tgts: const i64[3] = [10, 20, 30];
    let good: const i64[2] = [10, 30];
    let r = education_links::verify_links(tgts[..], 3, good[..], 2);
    assert(r.ok && r.checked_links == 2 && r.broken_links == 0);

    let bad_l: const i64[2] = [10, 99];
    let rb = education_links::verify_links(tgts[..], 3, bad_l[..], 2);
    assert(!rb.ok && rb.rc == 2 && rb.broken_links == 1);
    assert(education_links::links_diagnostic(rb.rc) == "broken_cross_reference_links");

    let e1 = education_links::verify_links(tgts[..], 0, good[..], 2);
    assert(!e1.ok && e1.rc == 1);
    assert(education_links::links_diagnostic(0) == "ok");
    assert(education_links::links_diagnostic(1) == "empty_target_registry");
    print("E2E OK");
}

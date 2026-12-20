import std;
import education_links from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let tgts: const i64[2] = [10, 20];
    var idx: i64 = 0;
    let l0s: const i64[4] = [10, 20, 30, 0];
    let l1s: const i64[4] = [10, 20, 99, 10];
    for a in 0..4 {
        for b in 0..4 {
            let ls: const i64[2] = [l0s[a], l1s[b]];
            let ok0 = l0s[a] == 10 || l0s[a] == 20;
            let ok1 = l1s[b] == 10 || l1s[b] == 20;
            let exp = ok0 && ok1;
            let r = education_links::verify_links(tgts[..], 2, ls[..], 2);
            let wb = (if !ok0 { 1 } else { 0 }) + (if !ok1 { 1 } else { 0 });
            let post = if exp { r.rc == 0 && r.broken_links == 0 } else { r.rc == 2 && r.broken_links == wb };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}

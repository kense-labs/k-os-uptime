import std;
import os_uptime from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let boots = [-1, 0, 100];
    let nows = [0, 50, 100, 90161];
    for cok in 0..2 {
        for bi in 0..3 {
            for ni in 0..4 {
                let b = boots[bi];
                let n = nows[ni];
                let exp = cok == 1 && b >= 0 && n >= b;
                let r = os_uptime::uptime(cok == 1, b, n);
                let post = if exp {
                    r.rc == 0 && r.total_secs == n - b && r.days * 86400 + r.hours * 3600 + r.minutes * 60 + r.seconds == n - b
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

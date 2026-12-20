import std;
import os_uptime from "..";

fn main() {
    let r = os_uptime::uptime(true, 1000, 1000 + 90061); // 1d 1h 1m 1s
    assert(r.ok && r.days == 1 && r.hours == 1 && r.minutes == 1 && r.seconds == 1);

    let z = os_uptime::uptime(true, 100, 100);
    assert(z.ok && z.total_secs == 0);

    let reg = os_uptime::uptime(true, 200, 100);
    assert(!reg.ok && reg.rc == 2);
    assert(os_uptime::uptime_diagnostic(reg.rc) == "clock regression or negative boot timestamp");
    let e1 = os_uptime::uptime(false, 0, 100);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}

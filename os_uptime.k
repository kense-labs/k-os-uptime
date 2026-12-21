namespace os_uptime;

import std;
import .internal.os_uptime_core;

struct UptimeInfo {
    ok:         bool = false,
    rc:         i64  = 0,
    total_secs: i64  = 0,
    days:       i64  = 0,
    hours:      i64  = 0,
    minutes:    i64  = 0,
    seconds:    i64  = 0,
}

inline fn uptime_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "monotonic uptime clock unavailable"; }
    return "clock regression or negative boot timestamp";
}

inline fn uptime(clock_ok: bool, boot_sec: i64, now_sec: i64) -> UptimeInfo {
    if !clock_ok {
        return UptimeInfo { ok: false, rc: 1, .. };
    }
    if now_sec < boot_sec || boot_sec < 0 {
        return UptimeInfo { ok: false, rc: 2, .. };
    }
    let elapsed = now_sec - boot_sec;
    let d = os_uptime_core::decompose_days(elapsed);
    let rem1 = elapsed % 86400;
    let h = rem1 / 3600;
    let rem2 = rem1 % 3600;
    let m = rem2 / 60;
    let s = rem2 % 60;
    return UptimeInfo { ok: true, rc: 0, total_secs: elapsed, days: d, hours: h, minutes: m, seconds: s };
}

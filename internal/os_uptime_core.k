namespace os_uptime_core;

import std;

inline fn decompose_days(secs: i64) -> i64 {
    return secs / 86400;
}

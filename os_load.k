namespace os_load;

import std;
import .internal.os_load_core;

struct LoadSnapshot {
    ok:            bool = false,
    rc:            i64  = 0,
    load1_x100:    i64  = 0,
    per_core_x100: i64  = 0,
    overloaded:    bool = false,
}

inline fn load_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "load average unavailable on this platform"; }
    return "invalid cpu core count or negative load sample";
}

inline fn load_average(supported: bool, cores: i64, load1_x100: i64, load5_x100: i64, load15_x100: i64) -> LoadSnapshot {
    if !supported {
        return LoadSnapshot { ok: false, rc: 1, .. };
    }
    if cores <= 0 || load1_x100 < 0 || load5_x100 < 0 || load15_x100 < 0 {
        return LoadSnapshot { ok: false, rc: 2, .. };
    }
    let per_core_x100 = os_load_core::per_core(load1_x100, cores);
    let overloaded = per_core_x100 > 100;
    return LoadSnapshot {
        ok:            true,
        rc:            0,
        load1_x100:    load1_x100,
        per_core_x100: per_core_x100,
        overloaded:    overloaded,
    };
}

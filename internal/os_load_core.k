namespace os_load_core;

import std;

inline fn per_core(load_x100: i64, cores: i64) -> i64 {
    return load_x100 / cores;
}
